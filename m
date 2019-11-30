From: "Latebricole" <32686187+Latebricole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghidra: Added desktop file
Date: Sat, 30 Nov 2019 21:50:29 +0000
Message-ID: <74752.patch.8404d980213a@nixpkgs.nixlore.dev>
In-Reply-To: <74752@nixpkgs.nixlore.dev>
References: <74752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74752/commits/8404d980213a89f6750cacea2b445f021785165b
X-GitHub-Login: Latebricole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a desktop file for Ghidra

Ghidra ships its icons as a .ico file, which isn't support by freedesktop. This means that to have icons, we need to extract the pngs from ghidra.ico, then copy them to the relevant folders.
This adds a requirement on a library to extract them, and also requires them to be copied over, which isn't ideal.


Potentially icotool from icoutils could be
---
 pkgs/tools/security/ghidra/default.nix | 28 +++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index f753c2d821d1..cb7d9bfec658 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -1,9 +1,19 @@
 { stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
-, openjdk11, pam
+, openjdk11, pam, makeDesktopItem, imagemagick
 }: let
 
   pkg_path = "$out/lib/ghidra";
 
+  desktopItem = makeDesktopItem {
+    name = "ghidra";
+    exec = "ghidra";
+    icon = "ghidra";
+    desktopName = "Ghidra";
+    genericName = "Ghidra Software Reverse Engineering Suite";
+    categories = "Development;";
+  };
+
+
 in stdenv.mkDerivation {
 
   name = "ghidra-9.1";
@@ -22,13 +32,29 @@ in stdenv.mkDerivation {
   buildInputs = [
     stdenv.cc.cc.lib
     pam
+    imagemagick
   ];
 
   dontStrip = true;
 
   installPhase = ''
     mkdir -p "${pkg_path}"
+    mkdir -p "${pkg_path}" "$out/share/applications"
     cp -a * "${pkg_path}"
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+    
+    convert "${pkg_path}/support/ghidra.ico" ghidra.png
+    rm ghidra-3.png
+    for size in 16 24 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+    done;
+    mv ghidra-0.png "$out/share/icons/hicolor/16x16/apps/ghidra.png"
+    mv ghidra-1.png "$out/share/icons/hicolor/24x24/apps/ghidra.png"
+    mv ghidra-2.png "$out/share/icons/hicolor/32x32/apps/ghidra.png"
+    mv ghidra-4.png "$out/share/icons/hicolor/48x48/apps/ghidra.png"
+    mv ghidra-5.png "$out/share/icons/hicolor/64x64/apps/ghidra.png"
+    mv ghidra-6.png "$out/share/icons/hicolor/128x128/apps/ghidra.png"
+    mv ghidra-7.png "$out/share/icons/hicolor/256x256/apps/ghidra.png"
   '';
 
   postFixup = ''
