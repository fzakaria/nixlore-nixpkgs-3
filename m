From: "Balletie" <skip_meesie@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pharo-vm: Add third-party libraries to LD_LIBRARY_PATH
Date: Wed, 10 May 2017 19:23:29 +0000
Message-ID: <25681.patch.a8f83994e083@nixpkgs.nixlore.dev>
In-Reply-To: <25681@nixpkgs.nixlore.dev>
References: <25681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25681/commits/a8f83994e083486b257b4de421462e9afcb5c6ee
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the third party libraries needed by the default Pharo
environment to the LD_LIBRARY_PATH, by using makeWrapper.
---
 pkgs/development/pharo/vm/build-vm.nix | 11 +++++++++--
 pkgs/development/pharo/vm/default.nix  |  2 +-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
index 1f9e82f866ee..a291ac39a523 100644
--- a/pkgs/development/pharo/vm/build-vm.nix
+++ b/pkgs/development/pharo/vm/build-vm.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, bash, unzip, glibc, openssl, gcc, mesa, freetype, xorg, alsaLib, cairo, makeDesktopItem }:
+{ stdenv, fetchurl, cmake, bash, unzip, glibc, openssl, gcc, mesa, freetype, xorg, alsaLib, cairo, makeDesktopItem, makeWrapper }:
 
 { name, src, binary-basename, ... }:
 
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     cd build/
   '';
   resources = ./resources;
+
+  LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [ cairo freetype ];
   installPhase = ''
     mkdir -p "$prefix/lib/$name"
 
@@ -67,10 +69,15 @@ stdenv.mkDerivation rec {
 
     chmod +x $prefix/bin/${binary-basename}-x $prefix/bin/${binary-basename}-nox
 
+    # Add cairo library to the library path.
+    wrapProgram $prefix/bin/${binary-basename}-x --prefix LD_LIBRARY_PATH : ${LD_LIBRARY_PATH}
+    wrapProgram $prefix/bin/${binary-basename}-nox --prefix LD_LIBRARY_PATH : ${LD_LIBRARY_PATH}
+
     ln -s "${pharo-share}/lib/"*.sources $prefix/lib/$name
   '';
 
-  buildInputs = [ bash unzip cmake glibc openssl gcc mesa freetype xorg.libX11 xorg.libICE xorg.libSM alsaLib cairo pharo-share ];
+  nativeBuildInputs = [ bash unzip cmake gcc makeWrapper ];
+  buildInputs = [ glibc openssl mesa freetype xorg.libX11 xorg.libICE xorg.libSM alsaLib cairo pharo-share ];
 
   meta = {
     description = "Clean and innovative Smalltalk-inspired environment";
diff --git a/pkgs/development/pharo/vm/default.nix b/pkgs/development/pharo/vm/default.nix
index aca5c37d2656..079d0c29ba5e 100644
--- a/pkgs/development/pharo/vm/default.nix
+++ b/pkgs/development/pharo/vm/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, bash, unzip, glibc, openssl, gcc, mesa, freetype, xorg, alsaLib, cairo, makeDesktopItem } @args:
+{ stdenv, fetchurl, cmake, bash, unzip, glibc, openssl, gcc, mesa, freetype, xorg, alsaLib, cairo, makeDesktopItem, makeWrapper } @args:
 
 rec {
   pharo-vm-build = import ./build-vm.nix args;
