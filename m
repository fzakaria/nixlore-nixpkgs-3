From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkGoDerivation: compose buildGoModule for tests internally
Date: Mon, 14 Dec 2026 07:36:24 +0000
Message-ID: <602229.patch.7b73257ede90@nixpkgs.nixlore.dev>
In-Reply-To: <602229@nixpkgs.nixlore.dev>
References: <602229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602229/commits/7b73257ede90297a18c1a4e09154f87ca7a1155c
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix    | 2 --
 pkgs/development/compilers/go/1.27.nix    | 2 --
 pkgs/development/compilers/go/generic.nix | 7 ++++---
 3 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index ac65f1af9d1f..4fd8f9d7129d 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -1,5 +1,4 @@
 {
-  buildGo126Module,
   callPackage,
   fetchurl,
 }:
@@ -18,7 +17,6 @@ mkGoDerivation (finalAttrs: {
     # gomod2nix. ref. https://github.com/NixOS/nixpkgs/pull/109127 (patchfile in PR has more context)
     ./go_no_vendor_checks-1.26.patch
   ];
-  buildGoModule = buildGo126Module;
   internalPIESupport = {
     android = [ "arm64" ];
     darwin = [
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 3e398bef7a3e..49146b01cf06 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -1,5 +1,4 @@
 {
-  buildGo127Module,
   callPackage,
   fetchurl,
 }:
@@ -18,7 +17,6 @@ mkGoDerivation (finalAttrs: {
     # gomod2nix. ref. https://github.com/NixOS/nixpkgs/pull/109127 (patchfile in PR has more context)
     ./go_no_vendor_checks-1.27.patch
   ];
-  buildGoModule = buildGo127Module;
   internalPIESupport = {
     android = [ "arm64" ];
     darwin = [
diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index 3dfc314404ce..96e1615a2b7e 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -9,19 +9,18 @@
   targetPackages,
   # for testing
   callPackage,
+  buildGoModule,
 }:
 
 lib.extendMkDerivation {
   constructDrv = stdenv.mkDerivation;
   excludeDrvArgNames = [
-    "buildGoModule"
     "internalPIESupport"
   ];
   extendDrvArgs =
     finalAttrs:
     {
       patches ? [ ],
-      buildGoModule,
       # An attrset representing the platforms the toolchain supports
       # PIE with internal linking for. The key is the GOOS; the value
       # is a list of GOARCHes.
@@ -182,7 +181,9 @@ lib.extendMkDerivation {
         inherit goBootstrap;
         tests = callPackage ./tests.nix {
           go = finalAttrs.finalPackage;
-          inherit buildGoModule;
+          buildGoModule = buildGoModule.override {
+            go = finalAttrs.finalPackage;
+          };
         };
 
         # Tests whether this version of Go supports PIE when internally linking.
