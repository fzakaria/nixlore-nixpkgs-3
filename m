From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: remove bad usages of recurseIntoAttrs
Date: Thu, 19 Jul 2018 22:26:39 +0000
Message-ID: <43832.patch.4c5280f09385@nixpkgs.nixlore.dev>
In-Reply-To: <43832@nixpkgs.nixlore.dev>
References: <43832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43832/commits/4c5280f0938506a201ed97d1f2d8e83dd36422d3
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
 4 files changed, 6 insertions(+), 7 deletions(-)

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
