From: "Frank Fang" <fangshijie2001@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wechat-uos: support native Wayland
Date: Mon, 09 Nov 2026 14:18:11 +0000
Message-ID: <585494.patch.2279bf96c4c9@nixpkgs.nixlore.dev>
In-Reply-To: <585494@nixpkgs.nixlore.dev>
References: <585494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585494/commits/2279bf96c4c92eb67159aa8178fa439930591ec0
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109141811.AKtTtwk1Y4Qk9NjN-bK5yB7GLmF4ErWlL4hkWNa0BQ8@z>

Use the same Qt platform detection as the `wechat` package: run natively under Wayland when WAYLAND_DISPLAY/XDG_SESSION_TYPE indicates it, and keep the X11 + fcitx/ibus path otherwise. Set XKB_CONFIG_ROOT and XLOCALEDIR, add the PipeWire/JACK runtime libraries used by the bundled media stack, and pass --ozone-platform=wayland to WeChatAppEx when NIXOS_OZONE_WL is set.

Assisted-by: omp deepseek/deepseek-flash
---
 pkgs/by-name/we/wechat-uos/package.nix | 53 +++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index c5a559c5a567..d408657efa86 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -34,6 +34,7 @@
   libxcb-render-util,
   libgbm,
   alsa-lib,
+  xkeyboard-config,
   wayland,
   atk,
   qt6,
@@ -50,6 +51,8 @@
   gdk-pixbuf,
   libexif,
   ffmpeg,
+  libjack2,
+  pipewire,
   pulseaudio,
   systemdLibs,
   libuuid,
@@ -61,6 +64,7 @@
   libnotify,
   krb5,
   buildFHSEnv,
+  makeShellWrapper,
   writeShellScript,
 }:
 let
@@ -135,6 +139,9 @@ let
     vulkan-loader
     systemdLibs
     wayland
+    libjack2
+    pipewire
+    xkeyboard-config
     pulseaudio
     qt6.qt5compat
     bzip2
@@ -162,7 +169,10 @@ let
     stdenvNoCC.mkDerivation {
       inherit pname src version;
 
-      nativeBuildInputs = [ dpkg ];
+      nativeBuildInputs = [
+        dpkg
+        makeShellWrapper
+      ];
 
       unpackPhase = ''
         runHook preUnpack
@@ -182,6 +192,19 @@ let
         runHook postInstall
       '';
 
+      postInstall = ''
+        appEx="$out/opt/apps/com.tencent.wechat/files/RadiumWMPF/runtime/WeChatAppEx"
+        if [ -e "$appEx" ]; then
+          wrapProgramShell "$appEx" \
+            --run '
+              if [ -n "''${NIXOS_OZONE_WL:-}" ] && [ -n "''${WAYLAND_DISPLAY:-}" ]; then
+                export GDK_BACKEND=wayland
+                set -- --ozone-platform=wayland "$@"
+              fi
+            '
+        fi
+      '';
+
       meta = {
         description = "Messaging app";
         homepage = "https://weixin.qq.com/";
@@ -203,20 +226,30 @@ in
 buildFHSEnv {
   inherit (wechat) pname version meta;
   runScript = writeShellScript "wechat-uos-launcher" ''
-    export QT_QPA_PLATFORM=xcb
     export QT_AUTO_SCREEN_SCALE_FACTOR=1
     export LD_LIBRARY_PATH=${lib.makeLibraryPath wechat-uos-runtime}
+    export XKB_CONFIG_ROOT=${xkeyboard-config}/share/X11/xkb
+    export XLOCALEDIR=${libx11}/share/X11/locale
+
+    if [[ -z ''${QT_QPA_PLATFORM:-} ]]; then
+      if [[ -n ''${WAYLAND_DISPLAY:-} || ''${XDG_SESSION_TYPE:-} = wayland ]]; then
+        export QT_QPA_PLATFORM=wayland
+        export QT_IM_MODULE=text-input-unstable-v3
+      else
+        export QT_QPA_PLATFORM=xcb
 
-    if [[ ''${XMODIFIERS} =~ fcitx ]]; then
-      export QT_IM_MODULE=fcitx
-      export GTK_IM_MODULE=fcitx
-    elif [[ ''${XMODIFIERS} =~ ibus ]]; then
-      export QT_IM_MODULE=ibus
-      export GTK_IM_MODULE=ibus
-      export IBUS_USE_PORTAL=1
+        if [[ ''${XMODIFIERS:-} =~ fcitx ]]; then
+          export QT_IM_MODULE=fcitx
+          export GTK_IM_MODULE=fcitx
+        elif [[ ''${XMODIFIERS:-} =~ ibus ]]; then
+          export QT_IM_MODULE=ibus
+          export GTK_IM_MODULE=ibus
+          export IBUS_USE_PORTAL=1
+        fi
+      fi
     fi
 
-    ${wechat.outPath}/opt/apps/com.tencent.wechat/files/wechat
+    ${wechat.outPath}/opt/apps/com.tencent.wechat/files/wechat "$@"
   '';
   extraInstallCommands = ''
     mkdir -p $out/share/applications
