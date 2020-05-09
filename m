From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Revert "autoModuleSignHook: sign when aggregated"
Date: Sat, 09 May 2020 20:26:19 +0000
Message-ID: <87426.patch.35f733f1bbca@nixpkgs.nixlore.dev>
In-Reply-To: <87426@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426/commits/35f733f1bbcabf62c2a849d94d0a47cee8d6c8cb
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4938fc45df57f95777554cb523d85074ada51f73.
---
 nixos/modules/system/boot/kernel.nix            |  2 +-
 pkgs/os-specific/linux/kernel/manual-config.nix |  3 +--
 pkgs/os-specific/linux/kmod/aggregator.nix      |  6 +-----
 pkgs/top-level/all-packages.nix                 | 11 ++---------
 4 files changed, 5 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 193b0768de29..ed7226331d70 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -166,7 +166,7 @@ in
         symlinks because modprobe only supports one directory.
       '';
       # Convert the list of path to only one path.
-      apply = pkgs.aggregateModules config.boot.kernelPackages.autoModuleSignHook;
+      apply = pkgs.aggregateModules;
     };
 
     system.requiredKernelConfig = mkOption {
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 1910ed3433e5..47c3e5023c82 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -55,8 +55,7 @@ let
 
   # Dependencies that are required to build kernel modules
   moduleBuildDependencies = optional (stdenv.lib.versionAtLeast version "4.14") libelf
-    # ++ extraModuleBuildDependencies
-    ;
+    ++ extraModuleBuildDependencies;
 
   installkernel = writeTextFile { name = "installkernel"; executable=true; text = ''
     #!${stdenv.shell} -e
diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index 7218d42d457d..cd138f1d7f55 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -1,10 +1,8 @@
-{ stdenvNoCC, kmod, modules, buildEnv, autoModuleSignHook, name ? "kernel-modules" }:
+{ stdenvNoCC, kmod, modules, buildEnv, name ? "kernel-modules" }:
 
 buildEnv {
   inherit name;
 
-  buildInputs = [ autoModuleSignHook ];
-
   paths = modules;
 
   postBuild =
@@ -33,7 +31,5 @@ buildEnv {
           rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*)
           ${kmod}/bin/depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
       fi
-
-      moduleSignPhase()
     '';
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf5d9b9cfb41..b080f3d3b819 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18843,13 +18843,6 @@ in
     # Obsolete aliases (these packages do not depend on the kernel).
     inherit (pkgs) odp-dpdk pktgen; # added 2018-05
 
-    autoModuleSignHook = makeSetupHook
-      { substitutions =
-        { kernel = kernel.dev + "/lib/modules/${kernel.modDirVersion}/build";
-          hash = if (kernel.configfile.structuredConfig ? MODULE_SIG_HASH)
-            then kernel.configfile.structuredConfig.MODULE_SIG_HASH.freeform else ""; }; }
-      ../os-specific/linux/kernel/sign-module.sh;
-
     acpi_call = callPackage ../os-specific/linux/acpi-call {};
 
     akvcam = callPackage ../os-specific/linux/akvcam {
@@ -19264,10 +19257,10 @@ in
 
   mmc-utils = callPackage ../os-specific/linux/mmc-utils { };
 
-  aggregateModules = autoModuleSignHook: modules:
+  aggregateModules = modules:
     callPackage ../os-specific/linux/kmod/aggregator.nix {
       inherit (buildPackages) kmod;
-      inherit modules autoModuleSignHook;
+      inherit modules;
     };
 
   multipart-parser-c = callPackage ../development/libraries/multipart-parser-c { };
