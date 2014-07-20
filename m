From: "Joachim Schiele" <js@lastlog.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snes9x-gtk: added changes requested by offlinehacker
Date: Sun, 20 Jul 2014 08:40:17 +0000
Message-ID: <3321.patch.de1ae606dbf9@nixpkgs.nixlore.dev>
In-Reply-To: <3321@nixpkgs.nixlore.dev>
References: <3321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3321/commits/de1ae606dbf980894f476d23e1bec92ecc20f80d
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/snes9x-gtk/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/emulators/snes9x-gtk/default.nix b/pkgs/misc/emulators/snes9x-gtk/default.nix
index e9805b277aab..760821e36543 100644
--- a/pkgs/misc/emulators/snes9x-gtk/default.nix
+++ b/pkgs/misc/emulators/snes9x-gtk/default.nix
@@ -1,16 +1,17 @@
 {stdenv, fetchurl, nasm, SDL, zlib, libpng, ncurses, mesa, intltool, gtk, pkgconfig, libxml2, x11, pulseaudio}:
 
-stdenv.mkDerivation {
-  name = "snes9x-gtk-1.53";
+stdenv.mkDerivation rec {
+  name = "snes9x-gtk-${version}";
+  version = "1.53";
 
   src = fetchurl {
-    url = http://files.ipherswipsite.com/snes9x/snes9x-1.53-src.tar.bz2;
+    url = "http://files.ipherswipsite.com/snes9x/snes9x-${version}-src.tar.bz2";
     sha256 = "9f7c5d2d0fa3fe753611cf94e8879b73b8bb3c0eab97cdbcb6ab7376efa78dc3";
   };
 
   buildInputs = [ nasm SDL zlib libpng ncurses mesa intltool gtk pkgconfig libxml2 x11 pulseaudio];
 
-  sourceRoot = "snes9x-1.53-src/gtk";
+  sourceRoot = "snes9x-${version}-src/gtk";
 
   configureFlags = "--prefix=$out/ --with-opengl";
 
@@ -22,7 +23,7 @@ stdenv.mkDerivation {
   meta = {
     description = "a portable, freeware Super Nintendo Entertainment System (SNES) emulator";
     longDescription = "Snes9x is a portable, freeware Super Nintendo Entertainment System (SNES) emulator. It basically allows you to play most games designed for the SNES and Super Famicom Nintendo game systems on your PC or Workstation; which includes some real gems that were only ever released in Japan.";
-    license = "LGPL";
+    license = stdenv.lib.licenses.lgpl2;
     maintainers = [ stdenv.lib.maintainers.qknight ];
     homepage = http://www.snes9x.com/;
   };
