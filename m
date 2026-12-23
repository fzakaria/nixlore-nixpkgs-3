From: "Alberth Matos" <alberth@matos.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapp: 1.3.7 -> 2.2.3
Date: Wed, 23 Dec 2026 01:07:29 +0000
Message-ID: <606232.patch.bf07dd0fe2a7@nixpkgs.nixlore.dev>
In-Reply-To: <606232@nixpkgs.nixlore.dev>
References: <606232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606232/commits/bf07dd0fe2a71c99fa3fdc8569058eb87edade0b
X-GitHub-Login: amatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymapp/linux.nix   | 47 ++++++++++++-----------------
 pkgs/by-name/ke/keymapp/package.nix | 18 +++--------
 2 files changed, 24 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/ke/keymapp/linux.nix b/pkgs/by-name/ke/keymapp/linux.nix
index 2bbc75904008..e2c3ac3c2f84 100644
--- a/pkgs/by-name/ke/keymapp/linux.nix
+++ b/pkgs/by-name/ke/keymapp/linux.nix
@@ -1,16 +1,17 @@
 {
-  stdenv,
-  copyDesktopItems,
   autoPatchelfHook,
-  wrapGAppsHook4,
-  makeDesktopItem,
-  libusb1,
-  webkitgtk_4_1,
+  dpkg,
+  gtk3,
+  libayatana-appindicator,
   libsoup_3,
+  meta,
   pname,
-  version,
   src,
-  meta,
+  stdenv,
+  udev,
+  version,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
   ...
 }:
 stdenv.mkDerivation {
@@ -22,24 +23,24 @@ stdenv.mkDerivation {
     ;
 
   nativeBuildInputs = [
-    copyDesktopItems
+    dpkg
     autoPatchelfHook
-    wrapGAppsHook4
+    wrapGAppsHook3
   ];
 
   buildInputs = [
-    libusb1
-    webkitgtk_4_1
+    gtk3
     libsoup_3
+    udev
+    webkitgtk_4_1
   ];
 
-  sourceRoot = ".";
-
   installPhase = ''
     runHook preInstall
 
-    install -m755 -D keymapp "$out/bin/keymapp"
-    install -Dm644 icon.png "$out/share/icons/keymapp.png"
+    cp -r usr $out
+    substituteInPlace $out/share/applications/Keymapp.desktop \
+      --replace-fail "Categories=" "Categories=Settings;HardwareSettings;"
 
     runHook postInstall
   '';
@@ -48,17 +49,7 @@ stdenv.mkDerivation {
     gappsWrapperArgs+=(--set-default '__NV_PRIME_RENDER_OFFLOAD' 1)
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "keymapp";
-      icon = "keymapp";
-      desktopName = "Keymapp";
-      categories = [
-        "Settings"
-        "HardwareSettings"
-      ];
-      type = "Application";
-      exec = "keymapp";
-    })
+  runtimeDependencies = [
+    libayatana-appindicator
   ];
 }
diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
index ac20c1f6b7c7..e9a2878368c3 100644
--- a/pkgs/by-name/ke/keymapp/package.nix
+++ b/pkgs/by-name/ke/keymapp/package.nix
@@ -4,26 +4,22 @@
   fetchurl,
   callPackage,
   autoPatchelfHook,
-  wrapGAppsHook4,
-  libusb1,
   libsoup_3,
   webkitgtk_4_1,
-  makeDesktopItem,
-  copyDesktopItems,
   undmg,
 }:
 let
   pname = "keymapp";
-  version = "1.3.7";
+  version = "2.2.3";
 
   sources = {
     aarch64-darwin = {
-      url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.dmg";
-      hash = "sha256-H6xRau7pWuSF5Aa6lblwi/Lg5KxC+HM3rtUMjX+hEE8=";
+      url = "https://downloads.zsa.io/files/keymapp/${version}/Keymapp_${version}_universal.dmg";
+      hash = "sha256-OBmBhi3a5Yb0UB1j8hsmGzn4AaFGRx0ApY5OpgwGwIs=";
     };
     x86_64-linux = {
-      url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
-      hash = "sha256-qHvHCDzWRhuhDg2kuU8kmikQDXElQtVEmPAelHz4aPo=";
+      url = "https://downloads.zsa.io/files/keymapp/${version}/Keymapp_${version}_amd64.deb";
+      hash = "sha256-G4XYLSUU/UkQy6LEv00NkbwcFPM6tAGXd6sxE7OBP/g=";
     };
   };
   src = fetchurl {
@@ -61,12 +57,8 @@ else
       version
       src
       meta
-      libusb1
       libsoup_3
       webkitgtk_4_1
       autoPatchelfHook
-      wrapGAppsHook4
-      copyDesktopItems
-      makeDesktopItem
       ;
   }
