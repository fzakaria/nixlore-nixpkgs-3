From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] purescript: inline properties used from pkgs
Date: Tue, 19 Mar 2019 22:38:37 +0000
Message-ID: <57927.patch.fb39447028a0@nixpkgs.nixlore.dev>
In-Reply-To: <57927@nixpkgs.nixlore.dev>
References: <57927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57927/commits/fb39447028a03ed2aa22d3079967405050a3711f
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: justinwoo <moomoowoo@gmail.com>
---
 .../purescript/purescript/default.nix         | 22 +++++++++----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
index fd20e17ca1d6..219c111b0804 100644
--- a/pkgs/development/compilers/purescript/purescript/default.nix
+++ b/pkgs/development/compilers/purescript/purescript/default.nix
@@ -1,13 +1,13 @@
-{ pkgs ? import <nixpkgs> {} }:
+{ stdenv, fetchurl, zlib, gmp, ncurses5 }:
 
 # from justinwoo/easy-purescript-nix
 # https://github.com/justinwoo/easy-purescript-nix/blob/d383972c82620a712ead4033db14110497bc2c9c/purs.nix
 
 let
-  dynamic-linker = pkgs.stdenv.cc.bintools.dynamicLinker;
+  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
 
   patchelf = libPath :
-    if pkgs.stdenv.isDarwin
+    if stdenv.isDarwin
       then ""
       else
         ''
@@ -16,28 +16,28 @@ let
           chmod u-w $PURS
         '';
 
-in pkgs.stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "purs-simple";
   version = "v0.12.3";
 
   src =
-    if pkgs.stdenv.isDarwin
+    if stdenv.isDarwin
     then
-    pkgs.fetchurl {
+    fetchurl {
       url = "https://github.com/purescript/purescript/releases/download/v0.12.3/macos.tar.gz";
       sha256 = "1f916gv4fz571l4jvr15xjnsvjyy4nljv2ii9njwlm7k6yr5m0qn";
     }
     else
-    pkgs.fetchurl {
+    fetchurl {
       url = "https://github.com/purescript/purescript/releases/download/v0.12.3/linux64.tar.gz";
       sha256 = "1fad862a2sv4njxbbcfzibbi585m6is3ywb94nmjl8ax254baj3i";
     };
 
 
-  buildInputs = [ pkgs.zlib
-                  pkgs.gmp
-                  pkgs.ncurses5];
-  libPath = pkgs.lib.makeLibraryPath buildInputs;
+  buildInputs = [ zlib
+                  gmp
+                  ncurses5 ];
+  libPath = lib.makeLibraryPath buildInputs;
   dontStrip = true;
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5cab6e79179..d466fe55e1f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7137,7 +7137,7 @@ in
 
   all-cabal-hashes = callPackage ../data/misc/hackage { };
 
-  purescript = callPackage ../development/compilers/purescript/purescript { inherit pkgs; };
+  purescript = callPackage ../development/compilers/purescript/purescript { };
 
   psc-package = haskell.lib.justStaticExecutables
     (haskellPackages.callPackage ../development/compilers/purescript/psc-package { });
