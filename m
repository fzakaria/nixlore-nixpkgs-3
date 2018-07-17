From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: remove bad usages of recurseIntoAttrs
Date: Tue, 17 Jul 2018 15:15:28 +0000
Message-ID: <43670.patch.65758cef8e24@nixpkgs.nixlore.dev>
In-Reply-To: <43670@nixpkgs.nixlore.dev>
References: <43670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43670/commits/65758cef8e24428d7f461605e1e2beb1f0276e55
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These either had no effect or didn’t make sense in the context.
---
 nixos/modules/hardware/video/amdgpu-pro.nix | 3 +--
 pkgs/applications/kde/default.nix           | 2 +-
 pkgs/development/compilers/rust/default.nix | 4 ++--
 pkgs/os-specific/bsd/default.nix            | 4 ++--
 pkgs/top-level/all-packages.nix             | 2 +-
 5 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
index 50af022b93c8..d6fb92113269 100644
--- a/nixos/modules/hardware/video/amdgpu-pro.nix
+++ b/nixos/modules/hardware/video/amdgpu-pro.nix
@@ -37,8 +37,7 @@ in
 
     boot.extraModulePackages = [ package ];
 
-    boot.kernelPackages =
-      pkgs.recurseIntoAttrs (pkgs.linuxPackagesFor kernel);
+    boot.kernelPackages = pkgs.linuxPackagesFor kernel;
 
     boot.blacklistedKernelModules = [ "radeon" ];
 
diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 8f64c8849311..4c5c99f532b4 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -26,7 +26,7 @@ still shows most of the available features is in `./gwenview.nix`.
 */
 
 {
-  stdenv, lib, libsForQt5, fetchurl, recurseIntoAttrs,
+  stdenv, lib, libsForQt5, fetchurl,
   plasma5, attica, phonon,
   okteta
 }:
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index d368c977f8f8..8d1e6edf45bb 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -1,11 +1,11 @@
-{ stdenv, callPackage, recurseIntoAttrs, makeRustPlatform, llvm, fetchurl
+{ stdenv, callPackage, makeRustPlatform, llvm, fetchurl
 , targets ? []
 , targetToolchains ? []
 , targetPatches ? []
 }:
 
 let
-  rustPlatform = recurseIntoAttrs (makeRustPlatform (callPackage ./bootstrap.nix {}));
+  rustPlatform = makeRustPlatform (callPackage ./bootstrap.nix {});
   version = "1.27.0";
   cargoVersion = "1.27.0";
   src = fetchurl {
diff --git a/pkgs/os-specific/bsd/default.nix b/pkgs/os-specific/bsd/default.nix
index a75c132b55a2..13159630cef8 100644
--- a/pkgs/os-specific/bsd/default.nix
+++ b/pkgs/os-specific/bsd/default.nix
@@ -1,5 +1,5 @@
-{ callPackages, recurseIntoAttrs }:
+{ callPackages }:
 
 rec {
-  netbsd = recurseIntoAttrs (callPackages ./netbsd {});
+  netbsd = callPackages ./netbsd {};
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1559e0edb6c..07e5e1a55bea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16865,7 +16865,7 @@ with pkgs;
     let
       mkApplications = import ../applications/kde;
       attrs = {
-        inherit stdenv lib libsForQt5 fetchurl recurseIntoAttrs;
+        inherit stdenv lib libsForQt5 fetchurl;
         inherit plasma5;
         inherit attica phonon;
         inherit okteta;
