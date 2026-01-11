From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] fcitx5-lotus: 6.1.1 -> 7.1.0
Date: Sun, 11 Jan 2026 05:17:54 +0000
Message-ID: <478929.patch.e00f7fff5e3f@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/e00f7fff5e3f73958c508fa4fac1745fd24e2917
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
index 994ce9ac8d37..f8dfb673ff64 100644
--- a/pkgs/by-name/fc/fcitx5-lotus/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -15,30 +15,21 @@
   libxcb,
   nix-update-script,
   pkg-config,
-  python3,
   qt6,
   udev,
+  wayland-scanner,
   xvfb-run,
 }:
 
-let
-  pythonEnv = python3.withPackages (
-    ps: with ps; [
-      dbus-python
-      pyqt6
-      qtpy
-    ]
-  );
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lotus";
-  version = "6.1.1";
+  version = "7.1.0";
 
   src = fetchFromGitHub {
     owner = "LotusInputMethod";
     repo = "fcitx5-lotus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bV1KtqE03bOPly8IvT/oSNnBFnIwp3uimmBuwSb6fW0=";
+    hash = "sha256-p0I+qFVUXJNCxbnO1hh/+4uj/eVES4pt90D3qL2V14Y=";
   };
 
   passthru = {
@@ -52,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.extra-cmake-modules
     pkg-config
     qt6.wrapQtAppsHook
+    wayland-scanner
   ];
 
   nativeCheckInputs = [
@@ -68,8 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     libinput
     libnotify
     libxcb
-    pythonEnv
     qt6.qtbase
+    qt6.qtdeclarative
     qt6.qtsvg
     udev
   ];
@@ -82,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  preCheck = ''
+    export NIXPKGS_QT6_QML_IMPORT_PATH=${qt6.qtdeclarative}/${qt6.qtbase.qtQmlPrefix}
+  '';
+
   cmakeFlags = [
     "-DLOTUS_ALT_EXECUTABLE_PREFIX=/nix/store/"
     "-DLOTUS_SETFACL_EXECUTABLE=${acl}/bin/setfacl"
@@ -89,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postFixup = ''
-    patchShebangs $out/share/fcitx5-lotus/settings-gui
     wrapQtApp $out/bin/fcitx5-lotus-settings \
       --prefix XDG_DATA_DIRS : "${hicolor-icon-theme}/share"
   '';
