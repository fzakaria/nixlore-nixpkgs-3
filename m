From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kombucha: init at 20261219011209
Date: Fri, 18 Dec 2026 17:38:49 +0000
Message-ID: <604321.patch.44bd684e1f55@nixpkgs.nixlore.dev>
In-Reply-To: <604321@nixpkgs.nixlore.dev>
References: <604321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604321/commits/44bd684e1f554ea1310b24ec828e73634577c21e
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kombucha/configure-flags.nix | 445 +++++++++++++++++++
 pkgs/by-name/ko/kombucha/package.nix         |  69 +++
 pkgs/by-name/ko/kombucha/sources.json        |  10 +
 pkgs/by-name/ko/kombucha/update.sh           |  58 +++
 4 files changed, 582 insertions(+)
 create mode 100644 pkgs/by-name/ko/kombucha/configure-flags.nix
 create mode 100644 pkgs/by-name/ko/kombucha/package.nix
 create mode 100644 pkgs/by-name/ko/kombucha/sources.json
 create mode 100755 pkgs/by-name/ko/kombucha/update.sh

diff --git a/pkgs/by-name/ko/kombucha/configure-flags.nix b/pkgs/by-name/ko/kombucha/configure-flags.nix
new file mode 100644
index 000000000000..d89f58bf4f76
--- /dev/null
+++ b/pkgs/by-name/ko/kombucha/configure-flags.nix
@@ -0,0 +1,445 @@
+# https://github.com/vinegarhq/kombucha/blob/20261213220021/.github/workflows/build.yml
+[
+  "--enable-archs=x86_64"
+  "--without-alsa"
+  "--disable-dxdiagn"
+  "--disable-mscoree"
+  "--disable-mshtml"
+  "--disable-tests"
+  "--disable-win16"
+  "--disable-winedbg"
+  "--disable-acledit"
+  "--disable-aclui"
+  "--disable-adsldpc"
+  "--disable-amsi"
+  "--disable-arp"
+  "--disable-atl110"
+  "--disable-atl80"
+  "--disable-atl90"
+  "--disable-atmlib"
+  "--disable-authz"
+  "--disable-avifile"
+  "--disable-bcp47langs"
+  "--disable-cabarc"
+  "--disable-cacls"
+  "--disable-capi2032"
+  "--disable-cdosys"
+  "--disable-certutil"
+  "--disable-chakra"
+  "--disable-cldapi"
+  "--disable-clock"
+  "--disable-clusapi"
+  "--disable-cng_sys"
+  "--disable-comcat"
+  "--disable-comm_drv16"
+  "--disable-commdlg"
+  "--disable-compobj"
+  "--disable-crtdll"
+  "--disable-cryptdll"
+  "--disable-cryptowinrt"
+  "--disable-cryptxml"
+  "--disable-ctapi32"
+  "--disable-ctl3d"
+  "--disable-ctl3d32"
+  "--disable-ctl3dv2"
+  "--disable-d3d12core"
+  "--disable-d3d8thk"
+  "--disable-d3dcompiler_33"
+  "--disable-d3dcompiler_34"
+  "--disable-d3dcompiler_35"
+  "--disable-d3dcompiler_36"
+  "--disable-d3dcompiler_37"
+  "--disable-d3dcompiler_38"
+  "--disable-d3dcompiler_40"
+  "--disable-d3dcompiler_41"
+  "--disable-d3dcompiler_42"
+  "--disable-d3dim"
+  "--disable-d3dim700"
+  "--disable-d3drm"
+  "--disable-d3dx10_33"
+  "--disable-d3dx10_34"
+  "--disable-d3dx10_35"
+  "--disable-d3dx10_36"
+  "--disable-d3dx10_37"
+  "--disable-d3dx10_38"
+  "--disable-d3dx10_39"
+  "--disable-d3dx10_40"
+  "--disable-d3dx10_41"
+  "--disable-d3dx10_42"
+  "--disable-d3dx10_43"
+  "--disable-d3dx11_42"
+  "--disable-d3dx11_43"
+  "--disable-d3dx9_24"
+  "--disable-d3dx9_25"
+  "--disable-d3dx9_26"
+  "--disable-d3dx9_27"
+  "--disable-d3dx9_28"
+  "--disable-d3dx9_29"
+  "--disable-d3dx9_30"
+  "--disable-d3dx9_31"
+  "--disable-d3dx9_32"
+  "--disable-d3dx9_33"
+  "--disable-d3dx9_34"
+  "--disable-d3dx9_35"
+  "--disable-d3dx9_36"
+  "--disable-d3dx9_37"
+  "--disable-d3dx9_38"
+  "--disable-d3dx9_39"
+  "--disable-d3dx9_40"
+  "--disable-d3dx9_41"
+  "--disable-d3dx9_42"
+  "--disable-d3dx9_43"
+  "--disable-dataexchange"
+  "--disable-davclnt"
+  "--disable-dbgeng"
+  "--disable-dciman32"
+  "--disable-ddeml"
+  "--disable-ddrawex"
+  "--disable-dhcpcsvc6"
+  "--disable-dhtmled_ocx"
+  "--disable-dism"
+  "--disable-dispdib"
+  "--disable-display_drv16"
+  "--disable-dmusic32"
+  "--disable-dplay"
+  "--disable-dplaysvr"
+  "--disable-dpnaddr"
+  "--disable-dpnhpast"
+  "--disable-dpnlobby"
+  "--disable-dpnsvr"
+  "--disable-dpvoice"
+  "--disable-dpvsetup"
+  "--disable-drmclien"
+  "--disable-dsquery"
+  "--disable-dsrole"
+  "--disable-dssenh"
+  "--disable-dsuiext"
+  "--disable-dx8vb"
+  "--disable-dxdiag"
+  "--disable-dxtrans"
+  "--disable-eject"
+  "--disable-expand"
+  "--disable-extrac32"
+  "--disable-faultrep"
+  "--disable-fc"
+  "--disable-feclient"
+  "--disable-fltlib"
+  "--disable-fltmgr_sys"
+  "--disable-fsutil"
+  "--disable-fwpuclnt"
+  "--disable-gameux"
+  "--disable-gamingtcui"
+  "--disable-gdi_exe16"
+  "--disable-gpkcsp"
+  "--disable-hrtfapo"
+  "--disable-httpapi"
+  "--disable-hvsimanagementapi"
+  "--disable-icacls"
+  "--disable-icinfo"
+  "--disable-icmp"
+  "--disable-icmui"
+  "--disable-icuin"
+  "--disable-icuuc"
+  "--disable-ieproxy"
+  "--disable-ifsmgr_vxd"
+  "--disable-imm"
+  "--disable-inetmib1"
+  "--disable-infosoft"
+  "--disable-initpki"
+  "--disable-inseng"
+  "--disable-iprop"
+  "--disable-irprops_cpl"
+  "--disable-itircl"
+  "--disable-joy_cpl"
+  "--disable-keyboard_drv16"
+  "--disable-klist"
+  "--disable-ksecdd_sys"
+  "--disable-ksproxy_ax"
+  "--disable-ksuser"
+  "--disable-ktmw32"
+  "--disable-loadperf"
+  "--disable-lodctr"
+  "--disable-lz32"
+  "--disable-lzexpand"
+  "--disable-magnification"
+  "--disable-makecab"
+  "--disable-mapistub"
+  "--disable-mf3216"
+  "--disable-mfplay"
+  "--disable-mgmtapi"
+  "--disable-mmcndmgr"
+  "--disable-mmdevldr_vxd"
+  "--disable-mmsystem"
+  "--disable-monodebg_vxd"
+  "--disable-mouse_drv16"
+  "--disable-mprapi"
+  "--disable-msacm"
+  "--disable-msasn1"
+  "--disable-mscat32"
+  "--disable-msctfmonitor"
+  "--disable-msctfp"
+  "--disable-msdelta"
+  "--disable-msdrm"
+  "--disable-msftedit"
+  "--disable-mshta"
+  "--disable-msidb"
+  "--disable-msident"
+  "--disable-msimsg"
+  "--disable-msinfo32"
+  "--disable-msisys_ocx"
+  "--disable-msls31"
+  "--disable-msnet32"
+  "--disable-msports"
+  "--disable-msscript_ocx"
+  "--disable-mssign32"
+  "--disable-mssip32"
+  "--disable-msvcirt"
+  "--disable-msvcm80"
+  "--disable-msvcm90"
+  "--disable-msvcp100"
+  "--disable-msvcp110"
+  "--disable-msvcp120"
+  "--disable-msvcp120_app"
+  "--disable-msvcp140_atomic_wait"
+  "--disable-msvcp60"
+  "--disable-msvcp70"
+  "--disable-msvcp71"
+  "--disable-msvcp80"
+  "--disable-msvcp90"
+  "--disable-msvcp_win"
+  "--disable-msvcr100"
+  "--disable-msvcr110"
+  "--disable-msvcr120"
+  "--disable-msvcr120_app"
+  "--disable-msvcr70"
+  "--disable-msvcr71"
+  "--disable-msvcr80"
+  "--disable-msvcr90"
+  "--disable-msvcrt20"
+  "--disable-msvcrt40"
+  "--disable-msvcrtd"
+  "--disable-msvideo"
+  "--disable-mtxdm"
+  "--disable-nddeapi"
+  "--disable-netio_sys"
+  "--disable-netsh"
+  "--disable-netstat"
+  "--disable-ninput"
+  "--disable-npptools"
+  "--disable-ntdsapi"
+  "--disable-ntprint"
+  "--disable-odbcbcp"
+  "--disable-odbccu32"
+  "--disable-ole2"
+  "--disable-ole2conv"
+  "--disable-ole2disp"
+  "--disable-ole2nls"
+  "--disable-ole2prox"
+  "--disable-ole2thk"
+  "--disable-olecli"
+  "--disable-olecli32"
+  "--disable-oledlg"
+  "--disable-olepro32"
+  "--disable-olesvr"
+  "--disable-olesvr32"
+  "--disable-olethk32"
+  "--disable-oleview"
+  "--disable-opcservices"
+  "--disable-packager"
+  "--disable-photometadatahandler"
+  "--disable-pidgen"
+  "--disable-pnputil"
+  "--disable-printui"
+  "--disable-profapi"
+  "--disable-progman"
+  "--disable-pstorec"
+  "--disable-pwrshplugin"
+  "--disable-qwave"
+  "--disable-rasapi16"
+  "--disable-rasapi32"
+  "--disable-rasdlg"
+  "--disable-regapi"
+  "--disable-regini"
+  "--disable-resutils"
+  "--disable-riched32"
+  "--disable-robocopy"
+  "--disable-rometadata"
+  "--disable-rsabase"
+  "--disable-rtutils"
+  "--disable-runas"
+  "--disable-rundll_exe16"
+  "--disable-samlib"
+  "--disable-sas"
+  "--disable-scarddlg"
+  "--disable-sccbase"
+  "--disable-schtasks"
+  "--disable-scrobj"
+  "--disable-scrrun"
+  "--disable-scsiport_sys"
+  "--disable-sdbinst"
+  "--disable-secedit"
+  "--disable-sensapi"
+  "--disable-setupx"
+  "--disable-setx"
+  "--disable-sfc"
+  "--disable-sfc_os"
+  "--disable-shell"
+  "--disable-shfolder"
+  "--disable-shutdown"
+  "--disable-slbcsp"
+  "--disable-snmpapi"
+  "--disable-softpub"
+  "--disable-sound_drv16"
+  "--disable-sppc"
+  "--disable-srclient"
+  "--disable-srvcli"
+  "--disable-storage"
+  "--disable-stress"
+  "--disable-strmdll"
+  "--disable-subst"
+  "--disable-svrapi"
+  "--disable-system_drv16"
+  "--disable-t2embed"
+  "--disable-tapi32"
+  "--disable-tbs"
+  "--disable-tdh"
+  "--disable-tdi_sys"
+  "--disable-threadpoolwinrt"
+  "--disable-toolhelp"
+  "--disable-traffic"
+  "--disable-twain"
+  "--disable-twaindsm"
+  "--disable-typelib"
+  "--disable-uianimation"
+  "--disable-uiribbon"
+  "--disable-unicows"
+  "--disable-uninstaller"
+  "--disable-unlodctr"
+  "--disable-updspapi"
+  "--disable-usbd_sys"
+  "--disable-user_exe16"
+  "--disable-utildll"
+  "--disable-vcomp"
+  "--disable-vcomp100"
+  "--disable-vcomp110"
+  "--disable-vcomp120"
+  "--disable-vcomp140"
+  "--disable-vcomp90"
+  "--disable-vdhcp_vxd"
+  "--disable-vdmdbg"
+  "--disable-ver"
+  "--disable-vga"
+  "--disable-view"
+  "--disable-virtdisk"
+  "--disable-vmm_vxd"
+  "--disable-vnbt_vxd"
+  "--disable-vnetbios_vxd"
+  "--disable-vssapi"
+  "--disable-vtdapi_vxd"
+  "--disable-vwin32_vxd"
+  "--disable-w32skrnl"
+  "--disable-w32sys"
+  "--disable-wdscore"
+  "--disable-webservices"
+  "--disable-wevtutil"
+  "--disable-wimgapi"
+  "--disable-win32s16"
+  "--disable-win87em"
+  "--disable-winaspi"
+  "--disable-winbio"
+  "--disable-winbrand"
+  "--disable-windebug"
+  "--disable-windows_devices_usb"
+  "--disable-windows_gaming_ui_gamebar"
+  "--disable-windows_graphics"
+  "--disable-windows_media"
+  "--disable-windows_media_speech"
+  "--disable-windows_networking"
+  "--disable-windows_perception_stub"
+  "--disable-windows_security_credentials_ui_userconsentverifier"
+  "--disable-windows_system_profile_systemmanufacturers"
+  "--disable-windows_ui_core_textinput"
+  "--disable-windows_web"
+  "--disable-windowscodecsext"
+  "--disable-wineandroid_drv"
+  "--disable-winebth_sys"
+  "--disable-winefile"
+  "--disable-winemenubuilder"
+  "--disable-winemine"
+  "--disable-winemsibuilder"
+  "--disable-winepath"
+  "--disable-wineps16_drv16"
+  "--disable-wineusb_sys"
+  "--disable-wing"
+  "--disable-wing32"
+  "--disable-winhelp_exe16"
+  "--disable-winnls"
+  "--disable-winnls32"
+  "--disable-winoldap_mod16"
+  "--disable-winscard"
+  "--disable-winsock"
+  "--disable-winsqlite3"
+  "--disable-winsta"
+  "--disable-wintab"
+  "--disable-winver"
+  "--disable-wlanui"
+  "--disable-wmasf"
+  "--disable-wmi"
+  "--disable-wmilib_sys"
+  "--disable-wmp"
+  "--disable-wnaspi32"
+  "--disable-wow32"
+  "--disable-wpc"
+  "--disable-wpcap"
+  "--disable-write"
+  "--disable-wsdapi"
+  "--disable-wshom_ocx"
+  "--disable-wsnmp32"
+  "--disable-wuapi"
+  "--disable-wuaueng"
+  "--disable-wusa"
+  "--disable-x3daudio1_0"
+  "--disable-x3daudio1_1"
+  "--disable-x3daudio1_2"
+  "--disable-x3daudio1_3"
+  "--disable-x3daudio1_4"
+  "--disable-x3daudio1_5"
+  "--disable-x3daudio1_6"
+  "--disable-x3daudio1_7"
+  "--disable-xactengine2_0"
+  "--disable-xactengine2_4"
+  "--disable-xactengine2_7"
+  "--disable-xactengine2_9"
+  "--disable-xactengine3_0"
+  "--disable-xactengine3_1"
+  "--disable-xactengine3_2"
+  "--disable-xactengine3_3"
+  "--disable-xactengine3_4"
+  "--disable-xactengine3_5"
+  "--disable-xactengine3_6"
+  "--disable-xactengine3_7"
+  "--disable-xapofx1_1"
+  "--disable-xapofx1_2"
+  "--disable-xapofx1_3"
+  "--disable-xapofx1_4"
+  "--disable-xapofx1_5"
+  "--disable-xaudio2_0"
+  "--disable-xaudio2_1"
+  "--disable-xaudio2_2"
+  "--disable-xaudio2_3"
+  "--disable-xaudio2_4"
+  "--disable-xaudio2_5"
+  "--disable-xaudio2_6"
+  "--disable-xaudio2_7"
+  "--disable-xaudio2_8"
+  "--disable-xaudio2_9"
+  "--disable-xinput1_1"
+  "--disable-xinput1_2"
+  "--disable-xinputuap"
+  "--disable-xolehlp"
+  "--disable-xpsprint"
+  "--disable-xpssvcs"
+  "--disable-wow64"
+  "--disable-wow64cpu"
+  "--disable-wow64win"
+]
diff --git a/pkgs/by-name/ko/kombucha/package.nix b/pkgs/by-name/ko/kombucha/package.nix
new file mode 100644
index 000000000000..5c7b44b34434
--- /dev/null
+++ b/pkgs/by-name/ko/kombucha/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  wine64Packages,
+  fetchFromGitHub,
+  gitMinimal,
+  sources ? lib.importJSON ./sources.json,
+  configureFlags ? import ./configure-flags.nix,
+}:
+
+let
+  kombuchaPatches = fetchFromGitHub {
+    owner = "vinegarhq";
+    repo = "kombucha";
+    tag = sources.kombucha.version;
+    inherit (sources.kombucha) hash;
+  };
+
+  wine = wine64Packages.unstable.override {
+    embedInstallers = true;
+    alsaSupport = false;
+  };
+in
+wine.overrideAttrs (
+  finalAttrs: oldAttrs: {
+    pname = "kombucha";
+    inherit (sources.kombucha) version;
+
+    src = fetchFromGitHub {
+      owner = "wine-mirror";
+      repo = "wine";
+      inherit (sources.wine) rev hash;
+    };
+
+    __structuredAttrs = true;
+
+    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
+      gitMinimal
+    ];
+
+    configureFlags = lib.remove "--enable-win64" oldAttrs.configureFlags ++ configureFlags;
+
+    # Smart way to do the patches instead of needing to update them manually
+    postPatch = (oldAttrs.postPatch or "") + ''
+      git apply ${kombuchaPatches}/patches/*.patch
+    '';
+
+    passthru = {
+      inherit kombuchaPatches;
+      wineRev = sources.wine.rev;
+      inherit (oldAttrs.passthru) pkgArches;
+
+      updateScript = ./update.sh;
+    };
+
+    meta = {
+      description = "Customized Wine builds for running Roblox Studio";
+      homepage = "https://github.com/vinegarhq/kombucha";
+      changelog = "https://github.com/vinegarhq/kombucha/releases/tag/${finalAttrs.version}";
+      license = lib.licenses.lgpl21Plus;
+      inherit (oldAttrs.meta) sourceProvenance;
+      mainProgram = "wine";
+      maintainers = with lib.maintainers; [
+        HeitorAugustoLN
+        jerryx77
+      ];
+      platforms = [ "x86_64-linux" ];
+    };
+  }
+)
diff --git a/pkgs/by-name/ko/kombucha/sources.json b/pkgs/by-name/ko/kombucha/sources.json
new file mode 100644
index 000000000000..6e6b5c5c2dbd
--- /dev/null
+++ b/pkgs/by-name/ko/kombucha/sources.json
@@ -0,0 +1,10 @@
+{
+  "kombucha": {
+    "version": "20261219011209",
+    "hash": "sha256-Pu+DXvPryt61f3N4CusG9DZWckXwRZSViq7oyHjR6es="
+  },
+  "wine": {
+    "rev": "c8cb72863a2413b76c292ed9f2bd79cfcd1ecb32",
+    "hash": "sha256-kG6A7jSaW0Xfm5M4JBNyfrqC0y8dFZIpd/XiWQHxktc="
+  }
+}
diff --git a/pkgs/by-name/ko/kombucha/update.sh b/pkgs/by-name/ko/kombucha/update.sh
new file mode 100755
index 000000000000..c7798729101f
--- /dev/null
+++ b/pkgs/by-name/ko/kombucha/update.sh
@@ -0,0 +1,58 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq yq-go nix coreutils
+
+set -euo pipefail
+
+cd pkgs/by-name/ko/kombucha
+
+old_version=$(jq -er ".kombucha.version" sources.json)
+
+repo="vinegarhq/kombucha"
+
+version=$(
+  curl -fsSL "https://api.github.com/repos/$repo/releases/latest" | jq -er ".tag_name"
+)
+
+if [[ "$version" == "$old_version" ]]; then
+  echo "Kombucha already up to date" >&2
+  exit 0
+fi
+
+workflow=$(
+  curl -fsSL "https://raw.githubusercontent.com/$repo/$version/.github/workflows/build.yml"
+)
+
+wine_rev=$(
+  yq -er ".on.workflow_dispatch.inputs.commit.default" <<<"$workflow"
+)
+
+echo "Updating kombucha from $old_version to $version" >&2
+
+prefetch() {
+  nix --extra-experimental-features nix-command store prefetch-file --json --unpack "$1" | jq -er ".hash"
+}
+
+hash=$(prefetch "https://github.com/$repo/archive/refs/tags/$version.tar.gz")
+wine_hash=$(prefetch "https://github.com/wine-mirror/wine/archive/$wine_rev.tar.gz")
+
+tmp=$(mktemp ./sources.json.XXXXXX)
+trap 'rm -f "$tmp"' EXIT
+
+jq -n \
+  --arg version "$version" \
+  --arg hash "$hash" \
+  --arg wineRev "$wine_rev" \
+  --arg wineHash "$wine_hash" \
+  '{
+      kombucha: {
+        version: $version,
+        hash: $hash
+      },
+      wine: {
+        rev: $wineRev,
+        hash: $wineHash
+      }
+    }' >"$tmp"
+
+chmod 644 "$tmp"
+mv "$tmp" sources.json
