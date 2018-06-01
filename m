From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] at-spi2-atk: build with meson
Date: Fri, 01 Jun 2018 16:34:20 +0000
Message-ID: <41365.patch.d663d6305131@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365/commits/d663d6305131f6fcee986960392869c81ca5fa91
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/at-spi2-atk/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/at-spi2-atk/default.nix b/pkgs/development/libraries/at-spi2-atk/default.nix
index 1e5d003654ce..6df75ec7eed9 100644
--- a/pkgs/development/libraries/at-spi2-atk/default.nix
+++ b/pkgs/development/libraries/at-spi2-atk/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, python, pkgconfig, popt, atk, libX11, libICE, xorg, libXi
+{ stdenv, fetchurl, pkgconfig, meson, ninja, libxml2
+, python, popt, atk, libX11, libICE, xorg, libXi
 , intltool, dbus-glib, at-spi2-core, libSM }:
 
 stdenv.mkDerivation rec {
@@ -12,9 +13,9 @@ stdenv.mkDerivation rec {
     sha256 = "0x9vc99ni46fg5dzlx67vbw0zqffr24gz8jvbdxbmzyvc5xw5w5l";
   };
 
-  nativeBuildInputs = [ pkgconfig intltool ];
+  nativeBuildInputs = [ meson ninja pkgconfig intltool ];
   buildInputs = [ python popt atk libX11 libICE xorg.libXtst libXi
-                  dbus-glib at-spi2-core libSM ];
+                  dbus-glib at-spi2-core libSM libxml2 ];
 
   doCheck = false; # needs dbus daemon
 
