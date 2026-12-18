From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vinegar: use standalone kombucha and add fhs env
Date: Fri, 18 Dec 2026 17:38:50 +0000
Message-ID: <604321.patch.9a29ba653ae6@nixpkgs.nixlore.dev>
In-Reply-To: <604321@nixpkgs.nixlore.dev>
References: <604321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604321/commits/9a29ba653ae655776c2a62d54fe56d40f5987f3d
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vi/vinegar/kombucha-configure-flags.nix   | 445 ------------------
 pkgs/by-name/vi/vinegar/package.nix           | 149 +++---
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 65 insertions(+), 531 deletions(-)
 delete mode 100644 pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix

diff --git a/pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix b/pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix
deleted file mode 100644
index 136e224e5cc2..000000000000
--- a/pkgs/by-name/vi/vinegar/kombucha-configure-flags.nix
+++ /dev/null
@@ -1,445 +0,0 @@
-# From: https://github.com/vinegarhq/kombucha/blob/20261129140919/.github/workflows/build.yml
-[
-  "--enable-archs=x86_64"
-  "--without-alsa"
-  "--disable-dxdiagn"
-  "--disable-mscoree"
-  "--disable-mshtml"
-  "--disable-tests"
-  "--disable-win16"
-  "--disable-winedbg"
-  "--disable-acledit"
-  "--disable-aclui"
-  "--disable-adsldpc"
-  "--disable-amsi"
-  "--disable-arp"
-  "--disable-atl110"
-  "--disable-atl80"
-  "--disable-atl90"
-  "--disable-atmlib"
-  "--disable-authz"
-  "--disable-avifile"
-  "--disable-bcp47langs"
-  "--disable-cabarc"
-  "--disable-cacls"
-  "--disable-capi2032"
-  "--disable-cdosys"
-  "--disable-certutil"
-  "--disable-chakra"
-  "--disable-cldapi"
-  "--disable-clock"
-  "--disable-clusapi"
-  "--disable-cng_sys"
-  "--disable-comcat"
-  "--disable-comm_drv16"
-  "--disable-commdlg"
-  "--disable-compobj"
-  "--disable-crtdll"
-  "--disable-cryptdll"
-  "--disable-cryptowinrt"
-  "--disable-cryptxml"
-  "--disable-ctapi32"
-  "--disable-ctl3d"
-  "--disable-ctl3d32"
-  "--disable-ctl3dv2"
-  "--disable-d3d12core"
-  "--disable-d3d8thk"
-  "--disable-d3dcompiler_33"
-  "--disable-d3dcompiler_34"
-  "--disable-d3dcompiler_35"
-  "--disable-d3dcompiler_36"
-  "--disable-d3dcompiler_37"
-  "--disable-d3dcompiler_38"
-  "--disable-d3dcompiler_40"
-  "--disable-d3dcompiler_41"
-  "--disable-d3dcompiler_42"
-  "--disable-d3dim"
-  "--disable-d3dim700"
-  "--disable-d3drm"
-  "--disable-d3dx10_33"
-  "--disable-d3dx10_34"
-  "--disable-d3dx10_35"
-  "--disable-d3dx10_36"
-  "--disable-d3dx10_37"
-  "--disable-d3dx10_38"
-  "--disable-d3dx10_39"
-  "--disable-d3dx10_40"
-  "--disable-d3dx10_41"
-  "--disable-d3dx10_42"
-  "--disable-d3dx10_43"
-  "--disable-d3dx11_42"
-  "--disable-d3dx11_43"
-  "--disable-d3dx9_24"
-  "--disable-d3dx9_25"
-  "--disable-d3dx9_26"
-  "--disable-d3dx9_27"
-  "--disable-d3dx9_28"
-  "--disable-d3dx9_29"
-  "--disable-d3dx9_30"
-  "--disable-d3dx9_31"
-  "--disable-d3dx9_32"
-  "--disable-d3dx9_33"
-  "--disable-d3dx9_34"
-  "--disable-d3dx9_35"
-  "--disable-d3dx9_36"
-  "--disable-d3dx9_37"
-  "--disable-d3dx9_38"
-  "--disable-d3dx9_39"
-  "--disable-d3dx9_40"
-  "--disable-d3dx9_41"
-  "--disable-d3dx9_42"
-  "--disable-d3dx9_43"
-  "--disable-dataexchange"
-  "--disable-davclnt"
-  "--disable-dbgeng"
-  "--disable-dciman32"
-  "--disable-ddeml"
-  "--disable-ddrawex"
-  "--disable-dhcpcsvc6"
-  "--disable-dhtmled_ocx"
-  "--disable-dism"
-  "--disable-dispdib"
-  "--disable-display_drv16"
-  "--disable-dmusic32"
-  "--disable-dplay"
-  "--disable-dplaysvr"
-  "--disable-dpnaddr"
-  "--disable-dpnhpast"
-  "--disable-dpnlobby"
-  "--disable-dpnsvr"
-  "--disable-dpvoice"
-  "--disable-dpvsetup"
-  "--disable-drmclien"
-  "--disable-dsquery"
-  "--disable-dsrole"
-  "--disable-dssenh"
-  "--disable-dsuiext"
-  "--disable-dx8vb"
-  "--disable-dxdiag"
-  "--disable-dxtrans"
-  "--disable-eject"
-  "--disable-expand"
-  "--disable-extrac32"
-  "--disable-faultrep"
-  "--disable-fc"
-  "--disable-feclient"
-  "--disable-fltlib"
-  "--disable-fltmgr_sys"
-  "--disable-fsutil"
-  "--disable-fwpuclnt"
-  "--disable-gameux"
-  "--disable-gamingtcui"
-  "--disable-gdi_exe16"
-  "--disable-gpkcsp"
-  "--disable-hrtfapo"
-  "--disable-httpapi"
-  "--disable-hvsimanagementapi"
-  "--disable-icacls"
-  "--disable-icinfo"
-  "--disable-icmp"
-  "--disable-icmui"
-  "--disable-icuin"
-  "--disable-icuuc"
-  "--disable-ieproxy"
-  "--disable-ifsmgr_vxd"
-  "--disable-imm"
-  "--disable-inetmib1"
-  "--disable-infosoft"
-  "--disable-initpki"
-  "--disable-inseng"
-  "--disable-iprop"
-  "--disable-irprops_cpl"
-  "--disable-itircl"
-  "--disable-joy_cpl"
-  "--disable-keyboard_drv16"
-  "--disable-klist"
-  "--disable-ksecdd_sys"
-  "--disable-ksproxy_ax"
-  "--disable-ksuser"
-  "--disable-ktmw32"
-  "--disable-loadperf"
-  "--disable-lodctr"
-  "--disable-lz32"
-  "--disable-lzexpand"
-  "--disable-magnification"
-  "--disable-makecab"
-  "--disable-mapistub"
-  "--disable-mf3216"
-  "--disable-mfplay"
-  "--disable-mgmtapi"
-  "--disable-mmcndmgr"
-  "--disable-mmdevldr_vxd"
-  "--disable-mmsystem"
-  "--disable-monodebg_vxd"
-  "--disable-mouse_drv16"
-  "--disable-mprapi"
-  "--disable-msacm"
-  "--disable-msasn1"
-  "--disable-mscat32"
-  "--disable-msctfmonitor"
-  "--disable-msctfp"
-  "--disable-msdelta"
-  "--disable-msdrm"
-  "--disable-msftedit"
-  "--disable-mshta"
-  "--disable-msidb"
-  "--disable-msident"
-  "--disable-msimsg"
-  "--disable-msinfo32"
-  "--disable-msisys_ocx"
-  "--disable-msls31"
-  "--disable-msnet32"
-  "--disable-msports"
-  "--disable-msscript_ocx"
-  "--disable-mssign32"
-  "--disable-mssip32"
-  "--disable-msvcirt"
-  "--disable-msvcm80"
-  "--disable-msvcm90"
-  "--disable-msvcp100"
-  "--disable-msvcp110"
-  "--disable-msvcp120"
-  "--disable-msvcp120_app"
-  "--disable-msvcp140_atomic_wait"
-  "--disable-msvcp60"
-  "--disable-msvcp70"
-  "--disable-msvcp71"
-  "--disable-msvcp80"
-  "--disable-msvcp90"
-  "--disable-msvcp_win"
-  "--disable-msvcr100"
-  "--disable-msvcr110"
-  "--disable-msvcr120"
-  "--disable-msvcr120_app"
-  "--disable-msvcr70"
-  "--disable-msvcr71"
-  "--disable-msvcr80"
-  "--disable-msvcr90"
-  "--disable-msvcrt20"
-  "--disable-msvcrt40"
-  "--disable-msvcrtd"
-  "--disable-msvideo"
-  "--disable-mtxdm"
-  "--disable-nddeapi"
-  "--disable-netio_sys"
-  "--disable-netsh"
-  "--disable-netstat"
-  "--disable-ninput"
-  "--disable-npptools"
-  "--disable-ntdsapi"
-  "--disable-ntprint"
-  "--disable-odbcbcp"
-  "--disable-odbccu32"
-  "--disable-ole2"
-  "--disable-ole2conv"
-  "--disable-ole2disp"
-  "--disable-ole2nls"
-  "--disable-ole2prox"
-  "--disable-ole2thk"
-  "--disable-olecli"
-  "--disable-olecli32"
-  "--disable-oledlg"
-  "--disable-olepro32"
-  "--disable-olesvr"
-  "--disable-olesvr32"
-  "--disable-olethk32"
-  "--disable-oleview"
-  "--disable-opcservices"
-  "--disable-packager"
-  "--disable-photometadatahandler"
-  "--disable-pidgen"
-  "--disable-pnputil"
-  "--disable-printui"
-  "--disable-profapi"
-  "--disable-progman"
-  "--disable-pstorec"
-  "--disable-pwrshplugin"
-  "--disable-qwave"
-  "--disable-rasapi16"
-  "--disable-rasapi32"
-  "--disable-rasdlg"
-  "--disable-regapi"
-  "--disable-regini"
-  "--disable-resutils"
-  "--disable-riched32"
-  "--disable-robocopy"
-  "--disable-rometadata"
-  "--disable-rsabase"
-  "--disable-rtutils"
-  "--disable-runas"
-  "--disable-rundll_exe16"
-  "--disable-samlib"
-  "--disable-sas"
-  "--disable-scarddlg"
-  "--disable-sccbase"
-  "--disable-schtasks"
-  "--disable-scrobj"
-  "--disable-scrrun"
-  "--disable-scsiport_sys"
-  "--disable-sdbinst"
-  "--disable-secedit"
-  "--disable-sensapi"
-  "--disable-setupx"
-  "--disable-setx"
-  "--disable-sfc"
-  "--disable-sfc_os"
-  "--disable-shell"
-  "--disable-shfolder"
-  "--disable-shutdown"
-  "--disable-slbcsp"
-  "--disable-snmpapi"
-  "--disable-softpub"
-  "--disable-sound_drv16"
-  "--disable-sppc"
-  "--disable-srclient"
-  "--disable-srvcli"
-  "--disable-storage"
-  "--disable-stress"
-  "--disable-strmdll"
-  "--disable-subst"
-  "--disable-svrapi"
-  "--disable-system_drv16"
-  "--disable-t2embed"
-  "--disable-tapi32"
-  "--disable-tbs"
-  "--disable-tdh"
-  "--disable-tdi_sys"
-  "--disable-threadpoolwinrt"
-  "--disable-toolhelp"
-  "--disable-traffic"
-  "--disable-twain"
-  "--disable-twaindsm"
-  "--disable-typelib"
-  "--disable-uianimation"
-  "--disable-uiribbon"
-  "--disable-unicows"
-  "--disable-uninstaller"
-  "--disable-unlodctr"
-  "--disable-updspapi"
-  "--disable-usbd_sys"
-  "--disable-user_exe16"
-  "--disable-utildll"
-  "--disable-vcomp"
-  "--disable-vcomp100"
-  "--disable-vcomp110"
-  "--disable-vcomp120"
-  "--disable-vcomp140"
-  "--disable-vcomp90"
-  "--disable-vdhcp_vxd"
-  "--disable-vdmdbg"
-  "--disable-ver"
-  "--disable-vga"
-  "--disable-view"
-  "--disable-virtdisk"
-  "--disable-vmm_vxd"
-  "--disable-vnbt_vxd"
-  "--disable-vnetbios_vxd"
-  "--disable-vssapi"
-  "--disable-vtdapi_vxd"
-  "--disable-vwin32_vxd"
-  "--disable-w32skrnl"
-  "--disable-w32sys"
-  "--disable-wdscore"
-  "--disable-webservices"
-  "--disable-wevtutil"
-  "--disable-wimgapi"
-  "--disable-win32s16"
-  "--disable-win87em"
-  "--disable-winaspi"
-  "--disable-winbio"
-  "--disable-winbrand"
-  "--disable-windebug"
-  "--disable-windows_devices_usb"
-  "--disable-windows_gaming_ui_gamebar"
-  "--disable-windows_graphics"
-  "--disable-windows_media"
-  "--disable-windows_media_speech"
-  "--disable-windows_networking"
-  "--disable-windows_perception_stub"
-  "--disable-windows_security_credentials_ui_userconsentverifier"
-  "--disable-windows_system_profile_systemmanufacturers"
-  "--disable-windows_ui_core_textinput"
-  "--disable-windows_web"
-  "--disable-windowscodecsext"
-  "--disable-wineandroid_drv"
-  "--disable-winebth_sys"
-  "--disable-winefile"
-  "--disable-winemenubuilder"
-  "--disable-winemine"
-  "--disable-winemsibuilder"
-  "--disable-winepath"
-  "--disable-wineps16_drv16"
-  "--disable-wineusb_sys"
-  "--disable-wing"
-  "--disable-wing32"
-  "--disable-winhelp_exe16"
-  "--disable-winnls"
-  "--disable-winnls32"
-  "--disable-winoldap_mod16"
-  "--disable-winscard"
-  "--disable-winsock"
-  "--disable-winsqlite3"
-  "--disable-winsta"
-  "--disable-wintab"
-  "--disable-winver"
-  "--disable-wlanui"
-  "--disable-wmasf"
-  "--disable-wmi"
-  "--disable-wmilib_sys"
-  "--disable-wmp"
-  "--disable-wnaspi32"
-  "--disable-wow32"
-  "--disable-wpc"
-  "--disable-wpcap"
-  "--disable-write"
-  "--disable-wsdapi"
-  "--disable-wshom_ocx"
-  "--disable-wsnmp32"
-  "--disable-wuapi"
-  "--disable-wuaueng"
-  "--disable-wusa"
-  "--disable-x3daudio1_0"
-  "--disable-x3daudio1_1"
-  "--disable-x3daudio1_2"
-  "--disable-x3daudio1_3"
-  "--disable-x3daudio1_4"
-  "--disable-x3daudio1_5"
-  "--disable-x3daudio1_6"
-  "--disable-x3daudio1_7"
-  "--disable-xactengine2_0"
-  "--disable-xactengine2_4"
-  "--disable-xactengine2_7"
-  "--disable-xactengine2_9"
-  "--disable-xactengine3_0"
-  "--disable-xactengine3_1"
-  "--disable-xactengine3_2"
-  "--disable-xactengine3_3"
-  "--disable-xactengine3_4"
-  "--disable-xactengine3_5"
-  "--disable-xactengine3_6"
-  "--disable-xactengine3_7"
-  "--disable-xapofx1_1"
-  "--disable-xapofx1_2"
-  "--disable-xapofx1_3"
-  "--disable-xapofx1_4"
-  "--disable-xapofx1_5"
-  "--disable-xaudio2_0"
-  "--disable-xaudio2_1"
-  "--disable-xaudio2_2"
-  "--disable-xaudio2_3"
-  "--disable-xaudio2_4"
-  "--disable-xaudio2_5"
-  "--disable-xaudio2_6"
-  "--disable-xaudio2_7"
-  "--disable-xaudio2_8"
-  "--disable-xaudio2_9"
-  "--disable-xinput1_1"
-  "--disable-xinput1_2"
-  "--disable-xinputuap"
-  "--disable-xolehlp"
-  "--disable-xpsprint"
-  "--disable-xpssvcs"
-  "--disable-wow64"
-  "--disable-wow64cpu"
-  "--disable-wow64win"
-]
diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 67923fd8a192..1d3cd69b6c12 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildGoModule,
-  wine64Packages,
   fetchFromGitHub,
   glib,
   makeBinaryWrapper,
@@ -11,85 +10,25 @@
   graphene,
   gtk4,
   libadwaita,
-  libGL,
-  libxkbcommon,
   pango,
   vulkan-headers,
   vulkan-loader,
-  wayland,
-  winetricks,
-  libxfixes,
-  libxcursor,
-  libx11,
   symlinkJoin,
   nix-update-script,
   gettext,
-  fetchurl,
+  kombucha,
+  winetricks,
+  buildFHSEnv,
 }:
-let
-  # Based on wine 11.22
-  kombuchaPatches = fetchFromGitHub {
-    name = "kombucha";
-    owner = "vinegarhq";
-    repo = "kombucha";
-    tag = "20261213220021";
-    hash = "sha256-jO62tbmR9p+3wJK7/Tbtnx5/Px/cn0u9Tf9hgjM9jDQ=";
-    meta.license = lib.licenses.lgpl21Only;
-  };
 
-  wineVersion = "11.22";
-
-  wine =
-    (wine64Packages.unstable.override {
-      dbusSupport = true;
-      embedInstallers = true;
-      pulseaudioSupport = true;
-      x11Support = true;
-      waylandSupport = true;
-      alsaSupport = false;
-    }).overrideAttrs
-      (oldAttrs: {
-        # Match upstream wine release for this kombucha release.
-        # Upstream devs downgraded wine 11.23 to 11.22 due to "a regression that would need further investigation"
-        # https://github.com/vinegarhq/kombucha/commit/7e443243989571011fe1937458a843b33429f978
-        version = wineVersion;
-        src = fetchurl {
-          url = "https://dl.winehq.org/wine/source/11.x/wine-${wineVersion}.tar.xz";
-          hash = "sha256-8XLpwb5z6GIFferh8OA86VkZmGxd+KGOHAgpw0hjye4=";
-        };
-
-        # https://github.com/vinegarhq/kombucha/blob/20261129140919/.github/workflows/build.yml
-        configureFlags =
-          lib.remove "--enable-win64" (oldAttrs.configureFlags or [ ])
-          ++ import ./kombucha-configure-flags.nix;
-        patches =
-          oldAttrs.patches or [ ]
-          ++ map (name: "${kombuchaPatches}/patches/${name}") [
-            "0001-winex11.drv-Move-Xfixes-extension-query-to-process_a.patch"
-            "0002-winex11-Use-XFixes-to-hide-cursor-before-warping-it.patch"
-            "0003-explorer-Enable-virtual-desktop-shell-by-default.patch"
-            "0004-ntdll-Add-kombucha_hacks.patch"
-            "0005-ntdll-HACK-Search-for-ucrtbase-using-common-rules.patch"
-            "0006-ntdll-Keep-more-LFH-block-groups-alive.patch"
-            "0007-ntdll-Use-default-loadorder-for-DXVK-DLLs.patch"
-            "0008-server-wineboot-Remove-syswow64-support-and-unnecess.patch"
-            "0009-win32u-Don-t-load-bitmap-only-TTF-fonts-without-bitm.patch"
-            "0010-wine.inf-Add-KombuchaOverrides.patch"
-            "0011-wineboot-Add-WINEBOOT_HIDE_DIALOG-environment-variab.patch"
-            "0012-winex11-Raise-hidden-windows-above-siblings-in-virtu.patch"
-            "0013-winex11.drv-Use-the-Win32-move-loop-under-Xwayland.patch"
-            "0014-winex11.drv-Don-t-let-the-WM-override-a-withdrawn-de.patch"
-            "0015-winex11.drv-Lock-the-cursor-under-Xwayland-when-it-s.patch"
-            "0016-wined3d-Detach-GL-contexts-from-destroyed-swapchains.patch"
-          ];
-      });
-in
 buildGoModule (finalAttrs: {
   pname = "vinegar";
   version = "1.9.4";
 
   __structuredAttrs = true;
 
+  withKombucha = true;
+
   src = fetchFromGitHub {
     owner = "vinegarhq";
     repo = "vinegar";
@@ -113,22 +52,15 @@ buildGoModule (finalAttrs: {
     graphene
     gtk4
     libadwaita
-    libGL
-    libxkbcommon
     pango.out
     vulkan-headers
     vulkan-loader
-    wayland
-    wine
-    winetricks
-    libx11
-    libxcursor
-    libxfixes
   ];
 
-  postPatch = ''
+  postPatch = lib.optionalString finalAttrs.withKombucha ''
     substituteInPlace internal/config/config.go \
-      --replace-fail 'cfg.Studio.WineRoot = dirs.WinePath' 'cfg.Studio.WineRoot = "${wine}"'
+      --replace-fail 'cfg.Studio.WineRoot = dirs.WinePath' \
+        'cfg.Studio.WineRoot = "${kombucha}"'
   '';
 
   buildPhase = ''
@@ -156,16 +88,18 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = ''
-    wrapProgram $out/bin/vinegar \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          wine
-          winetricks
-        ]
-      } \
-      --set-default PUREGOTK_LIB_FOLDER ${finalAttrs.passthru.libraryPath}/lib
-  '';
+  postInstall =
+    let
+      path = lib.makeBinPath [
+        kombucha
+        winetricks
+      ];
+    in
+    ''
+      wrapProgram $out/bin/vinegar \
+        ${lib.optionalString finalAttrs.withKombucha "--prefix PATH : ${path}"} \
+        --set-default PUREGOTK_LIB_FOLDER ${finalAttrs.passthru.libraryPath}/lib
+    '';
 
   passthru = {
     libraryPath = symlinkJoin {
@@ -183,6 +117,49 @@ buildGoModule (finalAttrs: {
     };
 
     updateScript = nix-update-script { };
+
+    # In the fhs version we let vinegar manage kombucha to keep upstream behavior
+    fhs =
+      let
+        vinegar = finalAttrs.finalPackage.overrideAttrs {
+          withKombucha = false;
+        };
+      in
+      buildFHSEnv {
+        inherit (vinegar) pname version meta;
+
+        runScript = lib.getExe vinegar;
+
+        targetPkgs =
+          pkgs: with pkgs; [
+            vinegar
+            dbus
+            fontconfig
+            freetype
+            gnutls
+            libglvnd
+            libpulseaudio
+            libunwind
+            libv4l
+            SDL2
+            udev
+            vulkan-loader
+            libx11
+            libxcomposite
+            libxcursor
+            libxext
+            libxi
+            libxrandr
+            libxrender
+            libxkbcommon
+            wayland
+            xkeyboard-config
+          ];
+        extraInstallCommands = ''
+          ln -s ${vinegar}/share $out/share
+          ln -s ${vinegar}/lib $out/lib
+        '';
+      };
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1794d8a4803..aae41349ea6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8518,6 +8518,8 @@ with pkgs;
   };
   neovim = wrapNeovim neovim-unwrapped { };
 
+  vinegar-fhs = vinegar.fhs;
+
   virtualboxKvm = lowPrio (
     virtualbox.override {
       enableKvm = true;
