From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] pkgs/top-level/config.nix: readd `haskellPackageOverrides` and deprecate it
Date: Sat, 09 Mar 2019 14:42:10 +0000
Message-ID: <57123.patch.52e5e070e491@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123/commits/52e5e070e49113320163e07366bffb602944596e
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes a removal of that attribute in ee1f34e9f1d89735d3ed78f8429d8435b807a247
less violent. Now it can be properly deprecated using the new infra.
---
 pkgs/top-level/config.nix           | 17 ++++++++++++++---
 pkgs/top-level/haskell-packages.nix |  4 ++--
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 324dc694509a..60d1538d07e1 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -1,6 +1,6 @@
 # This file defines the structure of the `config` nixpkgs option.
 
-{ lib, config, ... }:
+{ lib, options, config, ... }:
 
 with lib;
 
@@ -31,7 +31,7 @@ let
     default = super: {};
   } // args);
 
-  options = {
+  optionsDef = {
 
     /* Internal stuff */
 
@@ -125,6 +125,12 @@ let
       description = "Poor man's global overlay.";
     };
 
+    haskellPackageOverrides = mkMassRebuild {
+      type = types.uniq types.unspecified;
+      default = self: super: {};
+      description = "Haskell's overlay.";
+    };
+
     perlPackageOverrides = mkOverrides {
       description = "Poor man's perl overlay.";
     };
@@ -147,6 +153,11 @@ let
 
 in {
 
-  inherit options;
+  options = optionsDef;
+
+  config = {
+    warnings = optional (options.haskellPackageOverrides.highestPrio != 1500)
+      "`config.haskellPackageOverrides` is deprecated, override `haskell.packageOverrides` using overlays instead.";
+  };
 
 }
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index aeb3b471a149..399d42d5ff18 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1,4 +1,4 @@
-{ buildPackages, pkgs
+{ config, buildPackages, pkgs
 , newScope
 }:
 
@@ -103,7 +103,7 @@ in {
   };
 
   # Default overrides that are applied to all package sets.
-  packageOverrides = self : super : {};
+  packageOverrides = config.haskellPackageOverrides;
 
   # Always get compilers from `buildPackages`
   packages = let bh = buildPackages.haskell; in {
