From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] [DO NOT MERGE] pkgs/top-level: turn `localSystem` and `crossSystem` into `config` options
Date: Sat, 23 Feb 2019 03:46:45 +0000
Message-ID: <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227/commits/5a455a58aae1a394ab139265ff046f621bd21a37
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and use module magic to rename `config.platform` option into
`config.localSystem.platform`.

This removes `crossSystem ? localSystem` line because it was unused, it also was
semantically confusing as witnessed by the new comment about congruence in
this patch.
---
 pkgs/top-level/config.nix  | 35 ++++++++++++++++++++++++++++++++---
 pkgs/top-level/default.nix | 28 ++++++++++------------------
 pkgs/top-level/impure.nix  | 33 ++++++++++++++++-----------------
 3 files changed, 58 insertions(+), 38 deletions(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 5287109728e6..703b2d22354d 100644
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
 
@@ -47,6 +47,35 @@ let
       internal = true;
     };
 
+    /* System options */
+
+    platform = mkOption {
+      type = types.uniq types.unspecified;
+      description = "Local platform override";
+    };
+
+    localSystem = mkOption {
+      type = types.attrs;
+      # Allow setting the platform in the config file. This take precedence over
+      # the inferred platform, but not over an explicitly passed-in one.
+      apply = x: lib.systems.elaborate
+        (x // lib.optionalAttrs options.platform.isDefined config.platform);
+      description = "Local system";
+    };
+
+    # FIXME! NOTE: Not all functions are congruent in Nix, @oxij really hopes this is just a bug
+    # > $ nix-instantiate --eval -E 'with import ./lib; let f = systems.elaborate; x = { system = "x86_64-linux"; }; in f x == f x'
+    # > false
+    # This means that we have to hack around this bug to assign (!) `crossSystem` to `config.localSystem` by default
+    # else `crossSystem != localSystem` check in ../stdenv/default.nix will always be `true`,
+    # which would in turn cause stdenv to try to cross compile to our own platform, stdenv was not made for that.
+    # Hence we have to use the `apply` implementation below.
+    crossSystem = mkOption {
+      type = types.nullOr types.attrs;
+      apply = x: if x == null then config.localSystem else lib.systems.elaborate x;
+      description = "Cross system";
+    };
+
     /* Config options */
 
     inHydra = mkMeta {
@@ -194,6 +223,6 @@ let
 
 in {
 
-  inherit options;
+  options = optionsDef;
 
 }
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 070ec25e606a..dea5d43bc5b6 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -23,7 +23,7 @@
   localSystem
 
 , # The system packages will ultimately be run on.
-  crossSystem ? localSystem
+  crossSystem
 
 , # List of configuration modules to apply.
   configs ? []
@@ -40,23 +40,9 @@
   stdenvStages ? import ../stdenv
 } @ args:
 
-let # Rename the function arguments
-  crossSystem0 = crossSystem;
-
-in let
+let
   lib = import ../../lib;
 
-  # From a minimum of `system` or `config` (actually a target triple, *not*
-  # nixpkgs configuration), infer the other one and platform as needed.
-  localSystem = lib.systems.elaborate (
-    # Allow setting the platform in the config file. This take precedence over
-    # the inferred platform, but not over an explicitly passed-in one.
-    builtins.intersectAttrs { platform = null; } config
-    // args.localSystem);
-
-  crossSystem = if crossSystem0 == null then localSystem
-                else lib.systems.elaborate crossSystem0;
-
   # Massage e into a NixOS module.
   mkModule = e: { options, ... }@args:
     let
@@ -85,7 +71,12 @@ in let
   # Eval configs.
   configEval = lib.evalModules {
     modules = [
-      { _module.args = { inherit pkgs; }; }
+      {
+        _module.args = { inherit pkgs; };
+      }
+      {
+        inherit localSystem crossSystem;
+      }
       ./config.nix
     ] ++ map mkModule configs;
   };
@@ -132,7 +123,8 @@ in let
   boot = import ../stdenv/booter.nix { inherit lib allPackages; };
 
   stages = stdenvStages {
-    inherit lib localSystem crossSystem config overlays crossOverlays;
+    inherit lib config overlays crossOverlays;
+    inherit (config) localSystem crossSystem;
   };
 
   pkgs = boot stages;
diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 087bbcb7d234..185e3e401af3 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -56,19 +56,7 @@ let
 
 in
 
-{ # We combine legacy `system` and `platform` into `localSystem`, if
-  # `localSystem` was not passed. Strictly speaking, this is pure desugar, but
-  # it is most convient to do so before the impure `localSystem.system` default,
-  # so we do it now.
-  localSystem ? intersectAttrs { system = null; platform = null; } args
-
-, # These are needed only because nix's `--arg` command-line logic doesn't work
-  # with unnamed parameters allowed by ...
-  system ? localSystem.system
-, platform ? localSystem.platform
-, crossSystem ? null
-
-, # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
+{ # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
   # $HOME/.config/nixpkgs/config.nix.
   config ? null
 
@@ -80,6 +68,13 @@ in
   # fix-point made by Nixpkgs.
   overlays ? overlays_
 
+# These are needed only because nix's `--arg` command-line logic doesn't work
+# with unnamed parameters allowed by `...`
+, system ? null
+, platform ? null
+, localSystem ? null
+, crossSystem ? null
+
 , ...
 } @ args:
 
@@ -89,8 +84,12 @@ assert args ? localSystem -> !(args ? system || args ? platform);
 
 import ./. (removeAttrs args [ "system" "platform" "config" ] // {
   inherit configs overlays crossSystem;
-  # Fallback: Assume we are building packages on the current (build, in GNU
-  # Autotools parlance) system.
-  localSystem = (if args ? localSystem then {}
-                 else { system = builtins.currentSystem; }) // localSystem;
+
+  # Else we combine legacy `system` and `platform` into `localSystem`. Strictly
+  # speaking, this is pure desugar.
+  localSystem = args.localSystem or ({
+    # Fallback: Assume we are building packages on the current (build, in GNU
+    # Autotools parlance) system.
+    system = args.system or builtins.currentSystem;
+  } // (if args ? platform then { inherit (args) platform; } else {}));
 })
