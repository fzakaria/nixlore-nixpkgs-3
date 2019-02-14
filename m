From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] WIP
Date: Thu, 14 Feb 2019 10:25:33 +0000
Message-ID: <55755.patch.b289ad24ba96@nixpkgs.nixlore.dev>
In-Reply-To: <55755@nixpkgs.nixlore.dev>
References: <55755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55755/commits/b289ad24ba965fd6291be650490da2c5b7882d31
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix | 31 ++++++++++++++++++----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index c19dbdc1919a..b874434d575c 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -13,6 +13,9 @@ let
       ${concatStringsSep "\n" config.boot.kernelModules}
     '';
 
+  # genAssertion = item:
+  # toStruc
+
   requiredKernelConfigFromPackages = pkgs:
   let
     requiredKernelConfigs = map (x: x.meta.requiredKernelConfig or []) pkgs;
@@ -66,26 +69,25 @@ in
     };
 
     boot.enforceRequiredConfig = mkOption {
-      type = types.listOf types.attrs;
-      default = [];
-      example = literalExample "[ pkgs.kernelPatches.ubuntu_fan_4_4 ]";
+      type = types.bool;
+      default = false;
       description = ''
-        '';
+        Switch on to build kernel configuration so that it (allegedly) satisfies
+        requiredKernelConfig.
+      '';
     };
 
     boot.kernelConfig = mkOption {
-      # for now use str but in the end should use kernelItem
-      type = types.attrsOf types.str;
-      default = {};
+      # for now use attrs but in the end should use kernelItem
+      type = types.listOf types.attrs;
+      default = [];
       # example = literalExample "[ pkgs.kernelPatches.ubuntu_fan_4_4 ]";
       description = ''
         Declarative kernel configuration.
-        Also set by requiredKernelConfig when enforceRequiredConfig is set.
+        Completed by requiredKernelConfig when enforceRequiredConfig is set.
         '';
     };
 
-
-
     boot.kernelPatches = mkOption {
       type = types.listOf types.attrs;
       default = [];
@@ -289,18 +291,21 @@ in
         assertion = config: config.isYes option;
         message = "CONFIG_${option} is not yes!";
         configLine = "CONFIG_${option}=y";
+        structured = { option = kernel.yes; };
       };
 
       isNo = option: {
         assertion = config: config.isNo option;
         message = "CONFIG_${option} is not no!";
         configLine = "CONFIG_${option}=n";
+        structured = { option = kernel.no; };
       };
 
       isModule = option: {
         assertion = config: config.isModule option;
         message = "CONFIG_${option} is not built as a module!";
         configLine = "CONFIG_${option}=m";
+        structured = { option = kernel.module; };
       };
 
       ### Usually you will just want to use these two
@@ -309,6 +314,7 @@ in
         assertion = config: config.isEnabled option;
         message = "CONFIG_${option} is not enabled!";
         configLine = "CONFIG_${option}=y";
+        structured = { option = kernel.enable; };
       };
 
       # True if no or omitted
@@ -316,11 +322,14 @@ in
         assertion = config: config.isDisabled option;
         message = "CONFIG_${option} is not disabled!";
         configLine = "CONFIG_${option}=n";
+        structured = { option = kernel.no; };
       };
     };
 
 
-    boot.kernelConfig = mkIf config.boot.enforceRequiredConfig config.system.requiredKernelConfig;
+    boot.kernelConfig = mkIf config.boot.enforceRequiredConfig (
+      map (attrs: attrs.structured) config.system.requiredKernelConfig
+      );
 
     # The config options that all modules can depend upon
     system.requiredKernelConfig = with config.lib.kernelConfig; [
