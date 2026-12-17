From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go: factor out bootstrap into versioned builders
Date: Thu, 17 Dec 2026 17:57:04 +0000
Message-ID: <603867.patch.0569e5ad943d@nixpkgs.nixlore.dev>
In-Reply-To: <603867@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867/commits/0569e5ad943d908bc9cce5967c7e507c9d02d445
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this commit is to make bootstrapping from source
easier, both for out-of-tree users, and for in-tree if wanted.
Additionally, having the bootstrap toolchain separated by
version makes adding new versions with new requirements simpler.
---
 pkgs/development/compilers/go/1.26.nix    |  2 ++
 pkgs/development/compilers/go/1.27.nix    |  2 ++
 pkgs/development/compilers/go/generic.nix | 21 ++++++++++++++-------
 3 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index cfd20ee56cf2..9bb54a8d5c56 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -2,6 +2,7 @@
   buildGo126Module,
   callPackage,
   fetchurl,
+  buildPackages,
 }:
 
 let
@@ -37,4 +38,5 @@ mkGoDerivation (finalAttrs: {
       "arm64"
     ];
   };
+  bootstrap = buildPackages.callPackage ./bootstrap124.nix { };
 })
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 3e398bef7a3e..1d56f1d088ed 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -2,6 +2,7 @@
   buildGo127Module,
   callPackage,
   fetchurl,
+  buildPackages,
 }:
 
 let
@@ -39,4 +40,5 @@ mkGoDerivation (finalAttrs: {
       "arm64"
     ];
   };
+  bootstrap = buildPackages.callPackage ./bootstrap124.nix { };
 })
diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index 990ecfe5c82f..597b12a19aa8 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -7,6 +7,7 @@
   mailcap,
   buildPackages,
   targetPackages,
+  gccgo,
   # for testing
   callPackage,
 }:
@@ -16,11 +17,17 @@ lib.extendMkDerivation {
   excludeDrvArgNames = [
     "buildGoModule"
     "internalPIESupport"
+    "bootstrap"
+    "bootstrapOnly"
   ];
   extendDrvArgs =
     finalAttrs:
     {
       patches ? [ ],
+      bootstrap,
+      # Whether this toolchain is included solely for use in bootstrapping a later version
+      bootstrapOnly ? false,
+      # For tests only, which we don't care about when bootstrapping
       buildGoModule,
       # An attrset representing the platforms the toolchain supports
       # PIE with internal linking for. The key is the GOOS; the value
@@ -30,8 +37,6 @@ lib.extendMkDerivation {
       ...
     }:
     let
-      goBootstrap = buildPackages.callPackage ./bootstrap124.nix { };
-
       isCross = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
     in
     {
@@ -49,7 +54,8 @@ lib.extendMkDerivation {
         patchShebangs .
       '';
 
-      patches = [
+      # When bootstrapping, we want the toolchain unpatched for reproducibility + compatibility
+      patches = lib.optionals (!bootstrapOnly) ([
         (replaceVars ./iana-etc-1.25.patch {
           iana = iana-etc;
         })
@@ -66,7 +72,7 @@ lib.extendMkDerivation {
         ./remove-tools-1.11.patch
         ./go-env-go_ldso.patch
       ]
-      ++ patches;
+      ++ patches);
 
       env = {
         # These control the architectures we're building the toolchain itself for in make.bash.
@@ -94,7 +100,8 @@ lib.extendMkDerivation {
           else
             1;
 
-        GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
+        # gccgo has stdenv compiled in as libgo. The regular toolchain doesn't and needs it's source files
+        GOROOT_BOOTSTRAP = if (bootstrap == gccgo) then bootstrap else "${bootstrap}/share/go";
       }
       // lib.optionalAttrs isCross {
         # Go's "target architecture" is our host, so these variables are the compilers for
@@ -175,10 +182,10 @@ lib.extendMkDerivation {
         runHook postInstall
       '';
 
-      disallowedReferences = [ goBootstrap ];
+      disallowedReferences = [ bootstrap ];
 
       passthru = {
-        inherit goBootstrap;
+        inherit bootstrap;
         tests = callPackage ./tests.nix {
           go = finalAttrs.finalPackage;
           inherit buildGoModule;
