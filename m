From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go: factor out bootstrap into versioned builders
Date: Thu, 17 Dec 2026 17:57:04 +0000
Message-ID: <603867.patch.05e1753a03bf@nixpkgs.nixlore.dev>
In-Reply-To: <603867@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867/commits/05e1753a03bf04e6cb83138d99870f2c2acad048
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
 pkgs/development/compilers/go/generic.nix | 10 +++++-----
 3 files changed, 9 insertions(+), 5 deletions(-)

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
index 990ecfe5c82f..4efe6fd06c4f 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -16,11 +16,13 @@ lib.extendMkDerivation {
   excludeDrvArgNames = [
     "buildGoModule"
     "internalPIESupport"
+    "bootstrap"
   ];
   extendDrvArgs =
     finalAttrs:
     {
       patches ? [ ],
+      bootstrap,
       buildGoModule,
       # An attrset representing the platforms the toolchain supports
       # PIE with internal linking for. The key is the GOOS; the value
@@ -30,8 +32,6 @@ lib.extendMkDerivation {
       ...
     }:
     let
-      goBootstrap = buildPackages.callPackage ./bootstrap124.nix { };
-
       isCross = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
     in
     {
@@ -94,7 +94,7 @@ lib.extendMkDerivation {
           else
             1;
 
-        GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
+        GOROOT_BOOTSTRAP = "${bootstrap}/share/go";
       }
       // lib.optionalAttrs isCross {
         # Go's "target architecture" is our host, so these variables are the compilers for
@@ -175,10 +175,10 @@ lib.extendMkDerivation {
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
