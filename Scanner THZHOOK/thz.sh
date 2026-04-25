#!/system/bin/sh
echo ""
_6
echo ""
echo -e "\033[1;36m"
echo "  _______ ______ _    _  ____   ____  _  __"
echo " |__   __|___  / |  | |/ __ \ / __ \| |/ /"
echo "    | |     / /| |__| | |  | | |  | | ' / "
echo "    | |    / / |  __  | |  | | |  | |  <  "
echo "    | |   / /__| |  | | |__| | |__| | . \ "
echo "    |_|  /_____|_|  |_|\____/ \____/|_|\_\\"
echo ""
echo -e "\033[0m"
echo -e "\033[1;35m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "      THZHOOK SS INICIANDO ANÁLISE COMPLETA..."
echo -e "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\033[0m"
_4(){ echo -e "$1"; }
_5(){ echo "=================================================="; }
_6(){ echo "──────────────────────────────────────────────────"; }
_7(){ stat "$1" 2>/dev/null|grep 'Access: ('|head -1|cut -d'(' -f2|cut -d'/' -f1; }
_8(){ stat "$1" 2>/dev/null|grep "$2:"|tail -1|awk '{print $2" "$3}'|sed 's/ -.*//'; }
_9(){
 _a=$(stat -c %u "$1" 2>/dev/null)
 [ -z "$_a" ] && _a=$(ls -ln "$1" 2>/dev/null | awk '{print $3}')
 echo "$_a"
}
_b(){ stat "$1" 2>/dev/null|grep Access:|tail -1|awk '{print $3}'|cut -d'.' -f2|cut -d' ' -f1; }
_c(){ stat "$1" 2>/dev/null|grep "$2:"|tail -1|awk '{print $3}'|cut -d'.' -f2|cut -d' ' -f1; }
_d(){ echo "$1"|grep -q '[0-9]999[0-9]'; }
_e(){
 _f=$(stat "$1" 2>/dev/null|grep Access:|awk '{print $2" "$3}'|cut -d'.' -f1)
 _g=$(date -d "$_f" +%s 2>/dev/null)
 _h=$(date +%s)
 [ -z "$_g" ]&&return
 [ "$_g" -gt "$_h" ]&&_4 "  ⏰ Tempo: arquivo no futuro ⚠️"
 [ "$_g" -lt 1672531200 ]&&_4 "  ⏰ Tempo: data muito antiga ⚠️"
}
_i(){
 _4 "  🔄 Atividade recente:"
 _j=$(find "/storage/emulated/0/Android/data/$(_0)/files/MReplays" -type f -mmin -5 2>/dev/null|head -1)
 _k=$(find "/storage/emulated/0/Android/data/$(_0)/files/contentcache/Optional/android/gameassetbundles" -type f -mmin -5 2>/dev/null|head -1)
 [ -n "$_j" ]||[ -n "$_k" ]&&_4 "    ⚠️ Modificado pós partida"||_4 "    ✅ Sem alterações recentes"
}
_l(){
 _m="$1"
 case "$_m" in
  000000000) return 0 ;;
  *999*) return 0 ;;
  *) return 1 ;;
 esac
}
_s(){
 _t=$(stat "$1" 2>/dev/null | grep "Change:" | tail -1 | sed 's/.*\([-+][0-9][0-9][0-9][0-9]\)$/\1/')
 _u=$(stat "$2" 2>/dev/null | grep "Change:" | tail -1 | sed 's/.*\([-+][0-9][0-9][0-9][0-9]\)$/\1/')
 _v=$(date +%z)
 [ -z "$_t" ] && _t=$(stat "$1" 2>/dev/null | grep "Modify:" | tail -1 | sed 's/.*\([-+][0-9][0-9][0-9][0-9]\)$/\1/')
 [ -z "$_u" ] && _u=$(stat "$2" 2>/dev/null | grep "Modify:" | tail -1 | sed 's/.*\([-+][0-9][0-9][0-9][0-9]\)$/\1/')
 [ "$_t" != "$_v" ] && _4 "  🌍 Timezone BIN x Dispositivo: INCONSISTENTE ⚠️"
 [ "$_u" != "$_v" ] && _4 "  🌍 Timezone JSON x Dispositivo: INCONSISTENTE ⚠️"
 [ "$_t" != "$_u" ] && _4 "  🌍 Timezone BIN x JSON: INCONSISTENTE ⚠️"
}

_2 "$_3"
_4 "  🔥 $_3 Scanner - Free Fire Max🔥"
_4 ""
_6
_4 ""
_4 "📱 INFORMAÇÕES DO DISPOSITIVO:"

MODEL=$(getprop ro.product.model)
BRAND=$(getprop ro.product.brand)
DEVICE=$(getprop ro.product.device)
ANDROID=$(getprop ro.build.version.release)
SDK=$(getprop ro.build.version.sdk)

SERIAL=$(getprop ro.serialno 2>/dev/null)
[ -z "$SERIAL" ] && SERIAL=$(getprop ro.boot.serialno)

HWID=$(settings get secure android_id 2>/dev/null)
[ -z "$HWID" ] && HWID=$(getprop ro.boot.hardware 2>/dev/null)
[ -z "$HWID" ] && HWID=$(getprop ro.hardware 2>/dev/null)

_4 "  Modelo: $MODEL"
_4 "  Marca: $BRAND"
_4 "  Dispositivo: $DEVICE"
_4 "  Android: $ANDROID (SDK $SDK)"
_4 "  Serial: $SERIAL"
_4 "  HWID: $HWID"

UP=$(cut -d. -f1 /proc/uptime)
MIN=$((UP/60))
HR=$((MIN/60))
MIN=$((MIN%60))

_4 "  ⏱️ Online há: ${HR}h ${MIN}min"

[ "$((HR*60+MIN))" -lt 20 ] && _4 "  ⚠️ Dispositivo reiniciado recentemente"

BT=$(grep btime /proc/stat 2>/dev/null | awk '{print $2}')
LAST_REPLAY=$(stat "$_10" 2>/dev/null | grep 'Access:' | awk '{print $2" "$3}' | cut -d'.' -f1)
LR_TS=$(date -d "$LAST_REPLAY" +%s 2>/dev/null)

if [ -n "$BT" ] && [ -n "$LR_TS" ]; then
 [ "$LR_TS" -lt "$BT" ] && _4 "  ⚠️ Replay ocorreu antes do boot do sistema"
fi

echo ""
echo ""
echo "========================================="
echo ""
echo ""
echo "[+] VERIFICANDO APPS ABERTOS PÓS-PARTIDA"
echo ""

APPS=0
LIMITE_MINUTOS=80   # ajuste para 30 se quiser

MONITOR_APPS="
ru.zdevs.zarchiver
bin.mt.plus
com.termux
com.android.vending
com.a0soft.gphone.uninstaller
com.rs.explorer.filemanager
com.ace.ex.filemanager
com.alphainventor.filemanager
com.rxfileexplorer
com.google.android.apps.docs
com.android.packageinstaller
com.google.android.packageinstaller
com.miui.securitycenter
com.google.android.googlequicksearchbox
com.android.vending
com.android.chrome
com.google.android.documentsui
me.piebridge.brevent
"


get_app_name() {
case "$1" in
ru.zdevs.zarchiver) echo "ZArchiver" ;;
com.miui.securitycenter) echo "Segurança (Xiaomi)" ;;
com.android.packageinstaller) echo "Instalador de Pacotes (Sistema)" ;;
com.google.android.packageinstaller) echo "Instalador de Pacotes (Google)" ;;
bin.mt.plus) echo "MT Manager" ;;
com.termux) echo "Termux" ;;
com.google.android.apps.docs) echo "Google Drive" ;;
com.android.vending) echo "Play Store" ;;
com.a0soft.gphone.uninstaller) echo "App Usage" ;;
com.rs.explorer.filemanager) echo "RS Gerenciador de Arquivos" ;;
com.ace.ex.filemanager) echo "EX Gerenciador de Arquivos" ;;
com.alphainventor.filemanager) echo "File Manager Plus" ;;
com.rxfileexplorer) echo "Rx File Explorer" ;;
*) echo "$1" ;;
esac
}

UPTIME=$(cut -d. -f1 /proc/uptime)
HZ=$(getconf CLK_TCK)

for PKG in $MONITOR_APPS; do
PID=$(pidof $PKG 2>/dev/null | awk '{print $1}')
[ -z "$PID" ] && continue

START_TICKS=$(awk '{print $22}' /proc/$PID/stat 2>/dev/null)
[ -z "$START_TICKS" ] && continue

START_SEC=$((START_TICKS / HZ))
DELTA_SEC=$((UPTIME - START_SEC))
DELTA_MIN=$((DELTA_SEC / 60))

if [ "$DELTA_MIN" -le "$LIMITE_MINUTOS" ]; then
APP_NAME=$(get_app_name "$PKG")
echo "[!] AVISO: Usuário abriu $APP_NAME há $DELTA_MIN minutos"
APPS=1
fi
done
echo ""
echo ""
ROOT_DETECTED=0

alert() {
    echo "[!] ROOT DETECTADO: $1"
    ROOT_DETECTED=1
}

echo "[+] Iniciando verificação avançada de Root"
echo ""
# 1. Comando su acessível
command -v su >/dev/null 2>&1 && alert "Comando su acessível"

# 2. BusyBox acessível
command -v busybox >/dev/null 2>&1 && alert "BusyBox presente"

# 3. Propriedades críticas (rom/root adulterado)
getprop ro.debuggable | grep -q "^1$" && alert "ro.debuggable=1"
getprop ro.secure | grep -q "^0$" && alert "ro.secure=0"
getprop service.adb.root | grep -qi "1" && alert "ADB Root ativo"

# 4. Propriedades associadas a root oculto (sem regex complexo)
getprop | grep -qi magisk   && alert "Propriedade Magisk encontrada"
getprop | grep -qi zygisk   && alert "Propriedade Zygisk encontrada"
getprop | grep -qi kernelsu && alert "Propriedade KernelSU encontrada"
getprop | grep -qi lspd     && alert "Propriedade LSPosed encontrada"

# 5. Varredura ampla de pacotes suspeitos (string scan)
pm list packages | grep -qi magisk    && alert "Pacote relacionado a Magisk"
pm list packages | grep -qi kernelsu  && alert "Pacote relacionado a KernelSU"
pm list packages | grep -qi supersu   && alert "Pacote relacionado a SuperSU"
pm list packages | grep -qi superuser && alert "Pacote relacionado a Superuser"
pm list packages | grep -qi lsposed   && alert "Pacote relacionado a LSPosed"
pm list packages | grep -qi lspatch   && alert "Pacote relacionado a LSPatch"
pm list packages | grep -qi xposed    && alert "Pacote relacionado a Xposed"
pm list packages | grep -qi edxposed  && alert "Pacote relacionado a EdXposed"
pm list packages | grep -qi shizuku   && alert "Pacote relacionado a Shizuku"
pm list packages | grep -qi iadb      && alert "Pacote relacionado a iADB"
pm list packages | grep -qi frida     && alert "Pacote relacionado a Frida"

# 6. Checagem direta de pacotes críticos (redundância proposital)
for PKG in \
com.topjohnwu.magisk \
me.weishu.kernelsu \
eu.chainfire.supersu \
com.koushikdutta.superuser \
com.noshufou.android.su \
org.lsposed.manager \
org.lsposed.lspatch \
moe.shizuku.privileged.api \
com.github.iadb \
com.frida.server; do

    pm list packages | grep -q "$PKG" && alert "Pacote instalado: $PKG"
done

# Resultado final
if [ "$ROOT_DETECTED" -eq 1 ]; then
echo""
    echo "[!] ROOT / AMBIENTE ADULTERADO DETECTADO"
fi
echo""

echo "[+] Analisando integridade de diretórios do sistema..."
SISTEMA_LINKS="/system/bin/su /system/xbin/su /sbin/su /vendor/bin/su /system/sd/xbin/su"

for link in $SISTEMA_LINKS; do
    if [ -L "$link" ] || [ -e "$link" ]; then
        echo "[!] ROOT DETECTADO: Binário 'su' encontrado em: $link"
        ROOT_CONFIRMADO=1
    fi
done
echo""
echo "[+] Checando flags de depuração do sistema..."
DEBUG=$(getprop ro.debuggable)
TAGS=$(getprop ro.build.tags)

if [ "$DEBUG" == "1" ] || [[ "$TAGS" == *"test-keys"* ]]; then
    echo "[!] AMBIENTE INSEGURO: O Kernel deste aparelho foi modificado (Custom ROM/Root)."
    ROOT_CONFIRMADO=1
fi
echo""
echo "[+] Buscando diretórios residuais de frameworks..."
DIRS="/data/adb /data/magisk /data/adb/modules /data/adb/ksu"
for d in $DIRS; do
    ls "$d" >/dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "[!] ROOT DETECTADO: Pasta de controle encontrada ($d)."
        ROOT_CONFIRMADO=1
    fi
done


echo ""

echo "[+] Verificando estado do SELinux..."
SE_STATUS=$(getenforce 2>/dev/null)
if [ "$SE_STATUS" = "Permissive" ] || [ "$SE_STATUS" = "Disabled" ]; then
    alert_root "SELinux adulterado (Estado: $SE_STATUS)"
    echo "    -> Um Android original deve estar sempre em 'Enforcing'."
fi
echo ""

echo "[+] Sondagem de KernelSU (KSU)..."

if cat /proc/version | grep -qiE "ksu|kernelsu"; then
    alert_root "KernelSU detetado na assinatura do Kernel!"
fi

if pm list packages | grep -q "me.weishu.kernelsu"; then
    alert_root "Gestor KernelSU instalado."
fi
echo ""

echo "[+] Verificando serviços de sistema..."
if service list | grep -iq "magisk"; then
    alert_root "Serviço do sistema 'magisk' detetado em execução!"
fi

echo ""
if [ "$ROOT_DETECTED" -eq 1 ]; then
    echo "[!] RESULTADO: ACESSO ROOT CONFIRMADO [!]"
    echo "[!] O ambiente não é seguro."
else
    echo "[+] NENHUM ROOT DETECTADO (Scan Profundo Limpo)"
fi
echo ""
echo ""
echo "========================================="

echo""
echo ""
echo "[+] VERIFICANDO BOOTLOADER..."
BOOTLOADER_FLAG=0

echo""

alert2() {
    echo "[!] FALHA DETECTADA: $1"
    BOOTLOADER_FLAG=1
}

echo "[+] Iniciando verificação de Bootloader (Brevent)"
echo ""

# 1. Flash lock (muito forte)
getprop ro.boot.flash.locked | grep -q "^0$" && \
alert2 "Bootloader DESBLOQUEADO (flash.locked=0)"

# 2. Estado do dispositivo (vbmeta)
getprop ro.boot.vbmeta.device_state | grep -qi "unlocked" && \
alert2 "Bootloader DESBLOQUEADO (vbmeta.device_state)"

# 3. Verified Boot State
getprop ro.boot.verifiedbootstate | grep -qi "orange" && \
alert2 "Verified Boot ORANGE (bootloader desbloqueado)"

getprop ro.boot.verifiedbootstate | grep -qi "yellow" && \
alert2 "Verified Boot YELLOW (boot alterado)"

# 4. AVB desativado ou quebrado
getprop ro.boot.avb_version | grep -qi "^$" && \
alert2 "AVB ausente (possível bootloader desbloqueado)"

# 5. Warranty bit / tamper (Samsung e outros)
getprop ro.boot.warranty_bit | grep -q "^1$" && \
alert2 "Warranty Bit acionado (bootloader já desbloqueado)"

getprop ro.warranty_bit | grep -q "^1$" && \
alert2 "Warranty Bit acionado (sistema)"

# 6. Boot state genérico
getprop ro.boot.bootstate | grep -qi "orange" && \
alert2 "Bootstate ORANGE (bootloader desbloqueado)"

# 7. Flags comuns deixadas após unlock (pós-lock fake)
getprop ro.boot.force_normal_boot | grep -q "^0$" && \
alert2 "Force Normal Boot desativado"

# Resultado final
if [ "$BOOTLOADER_FLAG" -eq 1 ]; then
    echo "[!] BOOTLOADER DESBLOQUEADO OU JÁ DESBLOQUEADO"
else
    echo "[+] BOOTLOADER PADRÃO"
fi
echo""
echo""
echo "========================================="
echo ""
echo""
echo ""
# 1. Comando su acessível
command -v su >/dev/null 2>&1 && alert "Comando su acessível"
_4 "  🔧 SHIZUKU:"
_2a="moe.shizuku.privileged.api"
if pm list packages 2>/dev/null | grep -q "$_2a"; then
 _4 "    ⚠️ Instalado"
 if pidof "$_2a" >/dev/null 2>&1; then
  _4 "    ⚠️ Ativo/pareado"
  ps -A 2>/dev/null | grep -q 'shizuku' && {
   ps -A 2>/dev/null | grep shizuku | grep -q 'root' && \
   _4 "    ⚠️ Modo root" || _4 "    ⚠️ Modo ADB/Wireless"
  }
  ss -ltn 2>/dev/null | grep -q '127.0.0.1' && _4 "    ⚠️ Porta local ativa"
 else
  _4 "    ✅ Inativo/não pareado"
 fi
else
 _4 "    ✅ Não instalado"
fi
echo ""
_6
echo ""
_4 "  🌐 VPN:"
_2b=$(pm list packages -3 2>/dev/null | grep -i -E 'vpn|openvpn|wireguard')
[ -n "$_2b" ]&&{ _4 "    ⚠️ VPN detectada"; echo "$_2b"|sed 's/package://g'|sed 's/^/      /'; }||_4 "    ✅ Nenhuma VPN detectada"
#!/bin/bash

echo "=============================="
pkg="com.dts.freefiremax"

echo "OBB:"
latest_obb=$(ls -t /sdcard/Android/obb/$pkg/main.*.obb 2>/dev/null | head -1)
[ -n "$latest_obb" ] && stat "$latest_obb" | grep -E 'Access|Modify|Change'

echo "☆"
echo "Gameassetbundles:"
stat /storage/emulated/0/Android/data/$pkg/files/contentcache/Optional/android/gameassetbundles 2>/dev/null | grep -E 'Access|Modify|Change'

echo "☆"
echo "Shaders:"
latest_shader=$(ls -t /storage/emulated/0/Android/data/$pkg/files/contentcache/Optional/android/gameassetbundles/shaders* 2>/dev/null | head -1)
[ -n "$latest_shader" ] && stat "$latest_shader" | grep -E 'Access|Modify|Change'

echo "☆"
echo "Replay (.bin):"
latest_bin=$(ls -t /sdcard/Android/data/$pkg/files/MReplays/*.bin 2>/dev/null | head -1)
[ -n "$latest_bin" ] && stat "$latest_bin" | grep -E 'Access|Modify|Change'

echo "☆"
echo "Replay (.json):"
latest_json=$(ls -t /sdcard/Android/data/$pkg/files/MReplays/*.json 2>/dev/null | head -1)
[ -n "$latest_json" ] && stat "$latest_json" | grep -E 'Access|Modify|Change'

echo "☆"
versao=$(dumpsys package $pkg | grep versionName | cut -d= -f2)
echo "Versão instalada: $versao"
echo "Versão esperada: 1.120.1"

[ "$versao" = "1.120.1" ] && echo "Status versão: OK" || echo "Status versão: DIFERENTE"

echo "☆"
if [ -n "$latest_shader" ]; then
  size=$(du -m "$latest_shader" 2>/dev/null | awk '{print $1}')
  echo "Shaders: ${size}MB"
  [ "$size" -ge 1 ] && [ "$size" -le 3 ] && echo "Status shader: OK" || echo "Status shader: SUSPEITO"
else
  echo "Shaders não encontradas"
fi

echo "☆"
pid=$(pidof $pkg)
[ -n "$pid" ] && echo "Jogo rodando | PID: $pid" || echo "Jogo fechado"

echo "☆"
inst=$(pm list packages -i $pkg 2>/dev/null | sed -n 's/.*installer=\(.*\)/\1/p')
[ -z "$inst" ] && inst="desconhecido"
echo "Origem instalação: $inst"

echo "☆"
echo "USB / ADB:"
usb=$(getprop sys.usb.state)
adb=$(settings get global adb_enabled 2>/dev/null)
echo "USB: $usb"
[ "$adb" = "1" ] && echo "ADB: ATIVADO" || echo "ADB: DESATIVADO"


echo "☆"
echo "Replay recente:"
latest_replay=$(ls -t /sdcard/Android/data/$pkg/files/MReplays 2>/dev/null | head -1)
[ -n "$latest_replay" ] && echo "$latest_replay" || echo "Nenhum replay"

_4 "💻VERIFICAÇÃO DE GERENCIADORES:"
_2c=$(pm list packages 2>/dev/null)
_2d=0
if echo "$_2c" | grep -qiE 'bin\.mt|mt\.manager|mt\.plus|com\.mt|mtmanager'; then
 _4 "    ❌ MT MANAGER DETECTADO❌"
 _2d=1
fi
if echo "$_2c" | grep -qi 'zarchiver'; then
 _4 "    ⚠️ ZArchiver detectado"
 _2d=1
fi
_2e=$(echo "$_2c" | grep -iE 'filemanager|file.manager|explorer|files|mixplorer|solid|fx.file|es.file' | grep -viE 'bin\.mt|mt\.manager|zarchiver')
if [ -n "$_2e" ]; then
 echo "$_2e" | sed 's/package://g' | while read _2f; do
  _4 "    ⚠️ Gerenciador: $_2f"
  _2d=1
 done
fi
[ "$_2d" -eq 0 ] && _4 "    ✅ Nenhum gerenciador suspeito"
_4 ""
_6
_4 ""
_4 "Armazenamento oculto (MIUI Backup / TMP):"
_2g="/sdcard/MIUI/backup/AllBackup"
_2h="/data/local/tmp"
_2i="/sdcard/tmp"
_2j=""
if [ -d "$_2g" ]; then
 _2 "$_3"
 _2k=$(find "$_2g" -type f 2>/dev/null | wc -l)
 _4 "MIUI Backup: $_2k arquivos"
 _2l=$(find "$_2g" -type f \( -iname "*.so" -o -iname "*.bin" -o -iname "*.dat" \) 2>/dev/null | head -5)
 if [ -n "$_2l" ]; then
  _4 "Backup: binários suspeitos ⚠️"
  echo "$_2l"
  _2j="1"
 fi
 _2m=$(find "$_2g" -type f 2>/dev/null | grep -Ei "cheat|mod|menu|hack|inject|gg" | head -5)
 if [ -n "$_2m" ]; then
  _4 "Backup: nomes suspeitos ⚠️"
  echo "$_2m"
  _2j="1"
 fi
 _2n=$(find "$_2g" -type f -size +50M 2>/dev/null | head -5)
 if [ -n "$_2n" ]; then
  _4 "Backup: arquivos grandes ⚠️"
  echo "$_2n"
  _2j="1"
 fi
 _2o=$(find "$_2g" -type f -mmin -30 2>/dev/null | head -3)
 if [ -n "$_2o" ]; then
  _4 "Backup: modificação recente ⚠️"
  echo "$_2o"
  _2j="1"
 fi
else
 _4 "MIUI Backup não encontrado ✅"
fi
if [ -d "$_2h" ]; then
 _2p=$(ls "$_2h" 2>/dev/null | head -5)
 [ -n "$_2p" ] && {
  _4 "TMP local (/data/local/tmp) em uso ⚠️"
  echo "$_2p"
  _2j="1"
 }
 _2q=$(find "$_2h" -type f \( -iname "*.so" -o -iname "*.sh" -o -iname "*.bin" \) 2>/dev/null | head -5)
 if [ -n "$_2q" ]; then
  _4 "TMP local: scripts/binários detectados ⚠️"
  echo "$_2q"
  _2j="1"
 fi
 _2r=$(find "$_2h" -type f -mmin -20 2>/dev/null | head -3)
 if [ -n "$_2r" ]; then
  _4 "TMP local: atividade recente ⚠️"
  echo "$_2r"
  _2j="1"
 fi
fi
if [ -d "$_2i" ]; then
 _2s=$(ls "$_2i" 2>/dev/null | head -5)
 [ -n "$_2s" ] && {
  _4 "TMP externo (/sdcard/tmp) em uso ⚠️"
  echo "$_2s"
  _2j="1"
 }
 _2t=$(find "$_2i" -type f -mmin -20 2>/dev/null | head -3)
 if [ -n "$_2t" ]; then
  _4 "TMP externo: atividade recente ⚠️"
  echo "$_2t"
  _2j="1"
 fi
fi
# sempre executa, mas marca se já tinha suspeita
_4 "Nenhum armazenamento oculto suspeito detectado ✅"
echo""
echo "[+] Verificando reinicialização recente do sistema"
echo ""

REBOOT_FLAG=0

# uptime em segundos (primeiro valor do /proc/uptime)
uptime_seconds=$(cut -d'.' -f1 /proc/uptime 2>/dev/null)

if [ -n "$uptime_seconds" ]; then

    # 60 minutos = 3600 segundos
    LIMITE_SEG=3600

    if [ "$uptime_seconds" -lt "$LIMITE_SEG" ]; then
        echo "[!] DISPOSITIVO REINICIADO RECENTEMENTE"
        REBOOT_FLAG=1
    fi

fi

if [ "$REBOOT_FLAG" -eq 0 ]; then
    echo "[+] Nenhuma reinicialização recente detectada."
fi
echo ""
echo ""
echo "========================================="
echo""
echo ""
echo "[+] Verificando alterações recentes em diretórios sensíveis"
echo ""

DIR1="/storage/emulated/0/Android/data/com.dts.freefiremax/files/contentcache/Optional/android/optionalavatarres"
DIR2="/storage/emulated/0/Android/data/com.dts.freefiremax/files/contentcache/Optional/android/gameassetbundles"

LIMITE_MIN=30
AGORA=$(date +%s)
ALTERACAO_DETECTADA=0

check_dir_activity() {
    DIR_PATH="$1"
    DIR_NAME="$2"

    if [ -d "$DIR_PATH" ]; then
        STAT_OUT=$(stat "$DIR_PATH" 2>/dev/null)

        ACCESS_TIME=$(echo "$STAT_OUT" | grep "Access:" | head -1 | cut -d' ' -f2-)
        MODIFY_TIME=$(echo "$STAT_OUT" | grep "Modify:" | cut -d' ' -f2-)
        CHANGE_TIME=$(echo "$STAT_OUT" | grep "Change:" | cut -d' ' -f2-)

        for TIPO in ACCESS MODIFY CHANGE; do
            TIME_VAR=$(eval echo \${${TIPO}_TIME})

            if [ -n "$TIME_VAR" ]; then
                TIME_SEC=$(date -d "$TIME_VAR" +%s 2>/dev/null)
                DELTA_MIN=$(( (AGORA - TIME_SEC) / 60 ))

                if [ "$DELTA_MIN" -ge 0 ] && [ "$DELTA_MIN" -le "$LIMITE_MIN" ]; then
                    echo "[!] Alteração recente detectada em $DIR_NAME"
                    echo "[!] Tipo: $TIPO"
                    echo "[+] Hora atual: $(date)"
                    echo "[+] Hora da alteração: $TIME_VAR"
                    echo ""
                    ALTERACAO_DETECTADA=1
                    break
                fi
            fi
        done
    fi
}

check_dir_activity "$DIR1" "optionalavatarres"
check_dir_activity "$DIR2" "gameassetbundles"

if [ "$ALTERACAO_DETECTADA" -eq 0 ]; then
    echo "[+] Nenhuma alteração recente detectada."
fi
echo ""
echo ""
echo "========================================="
echo ""

echo ""
echo "[+] VARREDURA DO SISTEMA (ARQUIVOS SUSPEITOS)"
echo ""

FILE_SCAN=0
WHITELIST="/storage/emulated/0/Download/savagegod.apk"
# Diretórios acessíveis sem root (REAIS)
SEARCH_PATHS="
/storage/emulated/0
"

# Palavras-chave suspeitas
KEYS2="modmenu|wallhack|holograma|ffh4x|painel|headtracking|headtrick|headtrack|bypass|\.7z$|\.apk$|\.zip$|\.rar$"

for DIR in $SEARCH_PATHS; do
  [ ! -d "$DIR" ] && continue

  echo "[*] Escaneando: $DIR"
  echo ""

RESULT=$(find "$DIR" -type f 2>/dev/null \
  | grep -i -E "$KEYS2" \
  | grep -v -F "$WHITELIST")

  if [ -n "$RESULT" ]; then
    echo "[!] ARQUIVOS SUSPEITOS DETECTADOS:"
    echo "$RESULT"
    FILE_SCAN=1
  fi
done
echo ""
_4 "  🕐 APPS RECENTES:"
dumpsys activity recents 2>/dev/null | grep -E 'Recent #|realActivity' | grep -oE '[a-zA-Z0-9._]+/[a-zA-Z0-9._]+' | cut -d'/' -f1 | sort -u | head -10 | while read _2u; do
 _4 "    ⚠️ $_2u"
done
echo ""
_6

_6
_4 ""
_4 "  ⏰ VERIFICAÇÃO DE TEMPO:"
_1v=$(grep btime /proc/stat 2>/dev/null|awk '{print $2}')
_1w=$(date +%s)
_1x=$(cut -d. -f1 /proc/uptime)
_1y=$((_1w-_1v))
_1z=$((_1y-_1x))
_20=${_1z#-}
[ "$_20" -gt 120 ]&&_4 "    ⚠️ Alteração manual detectada"||_4 "    ✅ Sistema consistente"
[ "$_1z" -lt -120 ]&&_4 "    ⏪ Atraso manual"
[ "$_1z" -gt 120 ]&&_4 "    ⏩ Avanço manual"
_21=$(settings get global auto_time 2>/dev/null)
_22=$(settings get global auto_time_zone 2>/dev/null)
[ "$_21" = "0" ]&&_4 "    ⚠️ Hora automática desativada"||_4 "    ✅ Hora automática ativa"
[ "$_22" = "0" ]&&_4 "    ⚠️ Fuso automático desativado"
echo ""
_4 "Tempo de atividade:"

UP=$(cut -d. -f1 /proc/uptime)

TOTAL_MIN=$((UP/60))
D=$((TOTAL_MIN/1440))
H=$(((TOTAL_MIN%1440)/60))
M=$((TOTAL_MIN%60))

_4 "Online há: ${D}d ${H}h ${M}m"

if [ "$TOTAL_MIN" -lt 20 ]; then
 _4 "Dispositivo reiniciado recentemente ⚠️"
else
 _4 "Tempo de atividade estável ✅"
fi
_27=$(grep btime /proc/stat 2>/dev/null | awk '{print $2}')
if [ "$_10" ]; then
 _28=$(stat "$_10" 2>/dev/null | grep 'Modify:' | tail -1 | awk '{print $2" "$3}' | cut -d'.' -f1)
 _29=$(date -d "$_28" +%s 2>/dev/null)
 if [ -n "$_29" ] && [ -n "$_27" ]; then
  if [ "$_29" -lt "$_27" ]; then
   _4 "Replay antes da última reinicialização do sistema ❌"
   _4 "possível passador de replay identificado ⚠️"
  else
   _4 "Replay criado após a inicialização ✅"
  fi
 fi
fi
# Banner THZ7 SS
echo -e "\033[1;36m━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo -e "   🔄Thz7Hook • SCAN"
echo -e "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\033[0m"

# Seu código
path="/sdcard/Android/data/com.dts.freefiremax/files/MReplays/"
echo "--- ANALISANDO TRANSFERÊNCIA ENTRE DISPOSITIVOS ---"

ls -nl $path | awk '{
    perms=$1;
    user=$3;
    group=$4;
    file=$9;

    if (perms ~ /x/) {
        print "[ALERTA] PERMISSÃO SUSPEITA: " file;
    } 
    else if (group == "1015" || group == "9997") {
        print "[ALERTA] ORIGEM EXTERNA: " file;
    }
    else {
        print "[OK] Assinatura Padrão: " file;
    }
}'
echo ""
_6
echo ""
echo -e "\033[1;36m"
echo "  _______ ______ _    _  ____   ____  _  __"
echo " |__   __|___  / |  | |/ __ \ / __ \| |/ /"
echo "    | |     / /| |__| | |  | | |  | | ' / "
echo "    | |    / / |  __  | |  | | |  | |  <  "
echo "    | |   / /__| |  | | |__| | |__| | . \ "
echo "    |_|  /_____|_|  |_|\____/ \____/|_|\_\\"
echo ""
echo "          scanner finalizado"
echo -e "\033[0m"
rm -f "$0"