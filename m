From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] teamviewer: reduce runtime closure size
Date: Mon, 14 Dec 2026 19:39:02 +0000
Message-ID: <602439.patch.dcb1cfde490e@nixpkgs.nixlore.dev>
In-Reply-To: <602439@nixpkgs.nixlore.dev>
References: <602439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602439/commits/dcb1cfde490e6a31628b3a70d6265e51fae60868
X-GitHub-Login: nixpkgs-ci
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
index 4b35d31406cf..c733a9a2ee13 100644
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
@@ -160,15 +173,21 @@ stdenv.mkDerivation (finalAttrs: {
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
