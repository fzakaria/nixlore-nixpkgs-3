From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] teamviewer: reduce runtime closure size
Date: Wed, 16 Dec 2026 10:23:10 +0000
Message-ID: <603136.patch.e08be08b7981@nixpkgs.nixlore.dev>
In-Reply-To: <603136@nixpkgs.nixlore.dev>
References: <603136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603136/commits/e08be08b7981be2882f5aa0a7671b3f4f9179e2f
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strip debug sections from the bundled Qt 6 QML plugins.
Remove the Qt 5 wrapper hook, since that is not needed anymore. Instead,
declare the shared libraries needed by bundled Qt directly.

Assisted-By: GPT-6.2-sol
(cherry picked from commit 1d22ea10bd17a56bda27d1a004a2ef3a4b8abc31)
---
 pkgs/by-name/te/teamviewer/package.nix | 49 ++++++++++++++++++--------
 1 file changed, 34 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 9ed81413e608..322df40348a1 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
-  makeWrapper,
+  makeBinaryWrapper,
   xdg-utils,
   dbus,
   getconf,
@@ -17,11 +17,17 @@
   libxfixes,
   libxkbfile,
   libxshmfence,
+  libxi,
+  libice,
+  libglvnd,
+  wayland,
+  glib,
+  expat,
+  fontconfig,
+  freetype,
   coreutils,
-  libsForQt5,
   icu63,
   nss,
-  minizip,
   pipewire,
 }:
 
@@ -57,16 +63,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    makeWrapper
-    libsForQt5.wrapQtAppsHook
+    makeBinaryWrapper
   ];
   buildInputs = [
     stdenv.cc.cc.lib
-    minizip
     icu63
     nss
+    # Libraries needed by TeamViewer's bundled Qt 6.
+    dbus
+    expat
+    fontconfig
+    freetype
+    glib
+    libglvnd
+    libice
+    libsm
+    libxext
+    libxi
     libxkbfile
     libxshmfence
+    wayland
   ];
 
   installPhase = ''
@@ -90,9 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     # The legacy wl-shell plugin needs libQt6WlShellIntegration.so.6, which TeamViewer omits.
     rm "$out/share/teamviewer/tv_bin/RTlib/qt/plugins/wayland-shell-integration/libwl-shell-plugin.so"
 
-    # Teamviewer packages its own qt library files. So do not use nixpkgs qt files. These will cause issues
-    # See https://github.com/NixOS/nixpkgs/issues/321333
-
     ln -s $out/share/teamviewer/tv_bin/script/teamviewer $out/bin
     ln -s $out/share/teamviewer/tv_bin/teamviewerd $out/bin
     ln -s $out/share/teamviewer/tv_bin/desktop/com.teamviewer.*.desktop $out/share/applications
@@ -157,15 +170,21 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
-    wrapProgram $out/share/teamviewer/tv_bin/teamviewerd ''${makeWrapperArgs[@]}
+    concatTo wrapperArgs makeWrapperArgs
+    wrapProgram "$out/share/teamviewer/tv_bin/teamviewerd" "''${wrapperArgs[@]}"
+
+    # Use TeamViewer's bundled Qt and keep its desktop data on the search path.
+    wrapperArgs+=(--prefix XDG_DATA_DIRS : "$out/share")
+
     # tv_bin/script/teamviewer runs tvw_main which runs tv_bin/TeamViewer
-    wrapProgram $out/share/teamviewer/tv_bin/script/teamviewer ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
-    wrapProgram $out/share/teamviewer/tv_bin/teamviewer-config ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
-    wrapProgram $out/share/teamviewer/tv_bin/TeamViewer_Desktop ''${makeWrapperArgs[@]} ''${qtWrapperArgs[@]}
+    wrapProgram "$out/share/teamviewer/tv_bin/script/teamviewer" "''${wrapperArgs[@]}"
+    wrapProgram "$out/share/teamviewer/tv_bin/teamviewer-config" "''${wrapperArgs[@]}"
+    wrapProgram "$out/share/teamviewer/tv_bin/TeamViewer_Desktop" "''${wrapperArgs[@]}"
   '';
 
-  dontStrip = true;
-  dontWrapQtApps = true;
+  # The bundled QML plugins are outside stdenv's default strip directories.
+  stripDebugList = [ "share/teamviewer/tv_bin/RTlib/qt/qml" ];
+
   preferLocalBuild = true;
 
   passthru.updateScript = ./update-teamviewer.sh;
