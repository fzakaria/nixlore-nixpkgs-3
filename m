From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs config: apply module system
Date: Sun, 26 Jun 2016 20:53:37 +0000
Message-ID: <16531.patch.b0e60e95695f@nixpkgs.nixlore.dev>
In-Reply-To: <16531@nixpkgs.nixlore.dev>
References: <16531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16531/commits/b0e60e95695fa17e774d88a3e634d43a968bb291
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies the module system that is also used for NixOS. The most
desirable benefits are type checking, resolution control, and option
discoverability.
---
 pkgs/modules/module-list.nix |  3 +++
 pkgs/modules/overrides.nix   | 21 +++++++++++++++++++++
 pkgs/top-level/default.nix   | 20 +++++++-------------
 3 files changed, 31 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/modules/module-list.nix
 create mode 100644 pkgs/modules/overrides.nix

diff --git a/pkgs/modules/module-list.nix b/pkgs/modules/module-list.nix
new file mode 100644
index 000000000000..7f5061e6aede
--- /dev/null
+++ b/pkgs/modules/module-list.nix
@@ -0,0 +1,3 @@
+[
+  ./overrides.nix
+]
diff --git a/pkgs/modules/overrides.nix b/pkgs/modules/overrides.nix
new file mode 100644
index 000000000000..7dbb085baded
--- /dev/null
+++ b/pkgs/modules/overrides.nix
@@ -0,0 +1,21 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  isConfig = x:
+    builtins.isAttrs x || builtins.isFunction x;
+  configType = mkOptionType {
+    name = "nixpkgs config";
+    check = traceValIfNot isConfig;
+  };
+in
+
+{
+  options = {
+    packageOverrides = mkOption {
+        type = configType;
+        description = "Package overrides";
+    };
+  };
+}
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index cff8671b65d5..66887af1f090 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -35,9 +35,6 @@ let
 
   lib = import ../../lib;
 
-  # The contents of the configuration file found at $NIXPKGS_CONFIG or
-  # $HOME/.nixpkgs/config.nix.
-  # for NIXOS (nixos-rebuild): use nixpkgs.config option
   config =
     let
       inherit (builtins) getEnv pathExists;
@@ -46,19 +43,16 @@ let
       homeDir = getEnv "HOME";
       configFile2 = homeDir + "/.nixpkgs/config.nix";
 
-      configExpr =
+      rootModule =
         if config_ != null then config_
-        else if configFile != "" && pathExists configFile then import configFile
-        else if homeDir != "" && pathExists configFile2 then import configFile2
-        else {};
+        else if configFile != "" && pathExists configFile then [ configFile ]
+        else if homeDir != "" && pathExists configFile2 then [ configFile2 ]
+        else [];
 
     in
-      # allow both:
-      # { /* the config */ } and
-      # { pkgs, ... } : { /* the config */ }
-      if builtins.isFunction configExpr
-        then configExpr { inherit pkgs; }
-        else configExpr;
+    (lib.evalModules {
+      modules = rootModule ++ import ../modules/module-list.nix;
+    }).config;
 
   # Allow setting the platform in the config file. Otherwise, let's use a reasonable default (pc)
 
