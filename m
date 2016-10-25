From: "Timofei Kushnir" <timophey@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fix kernel override logic
Date: Tue, 25 Oct 2016 12:55:44 +0000
Message-ID: <19855.patch.8a697247139b@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855/commits/8a697247139bc0f7b6a60089e4b908d804bdd4f9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix     | 19 ++++++++++++++++---
 nixos/modules/testing/minimal-kernel.nix | 24 +++++++++++++++++++-----
 2 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index e751ff141f70..00c5fdc5ddfb 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
 
-  inherit (config.boot) kernelPatches;
+  inherit (config.boot) kernelPatches kernelOverrides;
 
   inherit (config.boot.kernelPackages) kernel;
 
@@ -24,9 +24,9 @@ in
     boot.kernelPackages = mkOption {
       default = pkgs.linuxPackages;
       apply = kernelPackages: kernelPackages.extend (self: super: {
-        kernel = super.kernel.override {
+        kernel = overrideDerivation (super.kernel.override {
           kernelPatches = super.kernel.kernelPatches ++ kernelPatches;
-        };
+        }) (origAttrs: kernelOverrides origAttrs);
       });
       # We don't want to evaluate all of linuxPackages for the manual
       # - some of it might not even evaluate correctly.
@@ -53,6 +53,19 @@ in
       description = "A list of additional patches to apply to the kernel.";
     };
 
+    boot.kernelOverrides = mkOption {
+      default = origAttrs: {};
+      example = literalExample ''
+        origAttrs: {
+          postUnpack = '''
+            rm -f .config
+          ''';
+        }
+      '';
+      defaultText = "origAttrs: {}";
+      description = "Overrides for kernel derivation.";
+    };
+
     boot.kernelParams = mkOption {
       type = types.listOf types.str;
       default = [ ];
diff --git a/nixos/modules/testing/minimal-kernel.nix b/nixos/modules/testing/minimal-kernel.nix
index a463cb803ade..51df7e99453f 100644
--- a/nixos/modules/testing/minimal-kernel.nix
+++ b/nixos/modules/testing/minimal-kernel.nix
@@ -1,18 +1,31 @@
 { config, pkgs, lib, ... }:
 
+with builtins;
+
 let
-  configfile = builtins.storePath (builtins.toFile "config" (lib.concatStringsSep "\n"
-    (map (builtins.getAttr "configLine") config.system.requiredKernelConfig))
+  removeAttrs = e: k: filter (x: x."${k}" != e."${k}");
+
+  uniqueAttrs = list: key:
+    if list == [] then []
+    else
+      let
+        x = head list;
+        xs = uniqueAttrs (lib.drop 1 list) key;
+      in [x] ++ removeAttrs x key xs;
+
+  uniqueReqKernConfig = uniqueAttrs config.system.requiredKernelConfig "configLine";
+
+  configfile = storePath (toFile "config" (lib.concatStringsSep "\n"
+    (map (getAttr "configLine") uniqueReqKernConfig))
   );
 
   origKernel = pkgs.buildLinux {
     inherit (pkgs.linux) src version;
     inherit configfile;
     allowImportFromDerivation = true;
-    kernelPatches = [ pkgs.kernelPatches.cifs_timeout_2_6_38 ];
   };
 
-  kernel = origKernel // (derivation (origKernel.drvAttrs // {
+  kernelOverrides = origAttrs: derivation (origKernel.drvAttrs // {
     configurePhase = ''
       runHook preConfigure
       mkdir ../build
@@ -20,9 +33,10 @@ let
       make $makeFlags "''${makeFlagsArray[@]}" KCONFIG_ALLCONFIG=${configfile} allnoconfig
       runHook postConfigure
     '';
-  }));
+  });
 
    kernelPackages = pkgs.linuxPackagesFor kernel;
 in {
+  boot.kernelOverrides = kernelOverrides;
   boot.kernelPackages = kernelPackages;
 }
