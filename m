From: "Timofei Kushnir" <timophey@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: fix minimal-kernel override mechanism
Date: Sat, 29 Oct 2016 12:45:49 +0000
Message-ID: <19970.patch.01dc42abbeed@nixpkgs.nixlore.dev>
In-Reply-To: <19970@nixpkgs.nixlore.dev>
References: <19970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19970/commits/01dc42abbeeda95feb807794f44b5b1ae703e13b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/testing/minimal-kernel.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/testing/minimal-kernel.nix b/nixos/modules/testing/minimal-kernel.nix
index a463cb803ade..cd9c1fd2849a 100644
--- a/nixos/modules/testing/minimal-kernel.nix
+++ b/nixos/modules/testing/minimal-kernel.nix
@@ -1,28 +1,25 @@
 { config, pkgs, lib, ... }:
 
+with builtins;
+
 let
-  configfile = builtins.storePath (builtins.toFile "config" (lib.concatStringsSep "\n"
-    (map (builtins.getAttr "configLine") config.system.requiredKernelConfig))
-  );
+  configfile = toFile "config" ((lib.concatStringsSep "\n"
+    (lib.unique (catAttrs "configLine" config.system.requiredKernelConfig))
+  ) + "\n");
 
-  origKernel = pkgs.buildLinux {
-    inherit (pkgs.linux) src version;
-    inherit configfile;
+  kernel = lib.makeOverridable (kernel: lib.overrideDerivation kernel (origAttrs: {
     allowImportFromDerivation = true;
-    kernelPatches = [ pkgs.kernelPatches.cifs_timeout_2_6_38 ];
-  };
 
-  kernel = origKernel // (derivation (origKernel.drvAttrs // {
     configurePhase = ''
       runHook preConfigure
-      mkdir ../build
+      mkdir -p ../build
       make $makeFlags "''${makeFlagsArray[@]}" mrproper
       make $makeFlags "''${makeFlagsArray[@]}" KCONFIG_ALLCONFIG=${configfile} allnoconfig
       runHook postConfigure
     '';
-  }));
+  })) pkgs.linuxPackages.kernel;
 
-   kernelPackages = pkgs.linuxPackagesFor kernel;
+  kernelPackages = pkgs.linuxPackagesFor kernel;
 in {
   boot.kernelPackages = kernelPackages;
 }
