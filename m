From: "Latebricole" <32686187+Latebricole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghidra: Added desktop file
Date: Sat, 30 Nov 2019 21:50:30 +0000
Message-ID: <74752.patch.beedb540681e@nixpkgs.nixlore.dev>
In-Reply-To: <74752@nixpkgs.nixlore.dev>
References: <74752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74752/commits/beedb540681e6b3355b307a2a885dc615efd2e70
X-GitHub-Login: Latebricole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a desktop file for Ghidra

Ghidra ships its icons as a .ico file, which isn't support by freedesktop. This means that to have icons, we need to extract the pngs from ghidra.ico, then copy them to the relevant folders.
This adds a requirement on a library to extract them, and also requires them to be copied over, which isn't ideal.
---
 pkgs/tools/security/ghidra/default.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index cb7d9bfec658..b3773725e6e9 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
-, openjdk11, pam, makeDesktopItem, imagemagick
+, openjdk11, pam, makeDesktopItem, icoutils
 }: let
 
   pkg_path = "$out/lib/ghidra";
@@ -32,7 +32,7 @@ in stdenv.mkDerivation {
   buildInputs = [
     stdenv.cc.cc.lib
     pam
-    imagemagick
+    icoutils
   ];
 
   dontStrip = true;
@@ -43,18 +43,13 @@ in stdenv.mkDerivation {
     cp -a * "${pkg_path}"
     ln -s ${desktopItem}/share/applications/* $out/share/applications
     
-    convert "${pkg_path}/support/ghidra.ico" ghidra.png
-    rm ghidra-3.png
-    for size in 16 24 32 48 64 128 256; do
-      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+    icotool -x "${pkg_path}/support/ghidra.ico"
+    rm ghidra_4_40x40x32.png
+    for f in ghidra_*.png; do
+      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -d"x" -f1-2)
+      mkdir -pv "$out/share/icons/hicolor/$res/apps"
+      mv "$f" "$out/share/icons/hicolor/$res/apps/ghidra.png"
     done;
-    mv ghidra-0.png "$out/share/icons/hicolor/16x16/apps/ghidra.png"
-    mv ghidra-1.png "$out/share/icons/hicolor/24x24/apps/ghidra.png"
-    mv ghidra-2.png "$out/share/icons/hicolor/32x32/apps/ghidra.png"
-    mv ghidra-4.png "$out/share/icons/hicolor/48x48/apps/ghidra.png"
-    mv ghidra-5.png "$out/share/icons/hicolor/64x64/apps/ghidra.png"
-    mv ghidra-6.png "$out/share/icons/hicolor/128x128/apps/ghidra.png"
-    mv ghidra-7.png "$out/share/icons/hicolor/256x256/apps/ghidra.png"
   '';
 
   postFixup = ''
