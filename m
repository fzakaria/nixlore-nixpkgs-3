From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] autoModuleSignHook: sign when aggregated
Date: Sat, 09 May 2020 20:26:18 +0000
Message-ID: <87426.patch.b82db9769677@nixpkgs.nixlore.dev>
In-Reply-To: <87426@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426/commits/b82db97696777accddc1d8714006211e3bf4e3ba
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix            |  2 +-
 pkgs/os-specific/linux/kernel/manual-config.nix |  3 ++-
 pkgs/os-specific/linux/kmod/aggregator.nix      |  6 +++++-
 pkgs/top-level/all-packages.nix                 | 11 +++++++++--
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index ed7226331d70..193b0768de29 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -166,7 +166,7 @@ in
         symlinks because modprobe only supports one directory.
       '';
       # Convert the list of path to only one path.
-      apply = pkgs.aggregateModules;
+      apply = pkgs.aggregateModules config.boot.kernelPackages.autoModuleSignHook;
     };
 
     system.requiredKernelConfig = mkOption {
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 47c3e5023c82..1910ed3433e5 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -55,7 +55,8 @@ let
 
   # Dependencies that are required to build kernel modules
   moduleBuildDependencies = optional (stdenv.lib.versionAtLeast version "4.14") libelf
-    ++ extraModuleBuildDependencies;
+    # ++ extraModuleBuildDependencies
+    ;
 
   installkernel = writeTextFile { name = "installkernel"; executable=true; text = ''
     #!${stdenv.shell} -e
diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index cd138f1d7f55..7218d42d457d 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -1,8 +1,10 @@
-{ stdenvNoCC, kmod, modules, buildEnv, name ? "kernel-modules" }:
+{ stdenvNoCC, kmod, modules, buildEnv, autoModuleSignHook, name ? "kernel-modules" }:
 
 buildEnv {
   inherit name;
 
+  buildInputs = [ autoModuleSignHook ];
+
   paths = modules;
 
   postBuild =
@@ -31,5 +33,7 @@ buildEnv {
           rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*)
           ${kmod}/bin/depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
       fi
+
+      moduleSignPhase()
     '';
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b080f3d3b819..cf5d9b9cfb41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18843,6 +18843,13 @@ in
     # Obsolete aliases (these packages do not depend on the kernel).
     inherit (pkgs) odp-dpdk pktgen; # added 2018-05
 
+    autoModuleSignHook = makeSetupHook
+      { substitutions =
+        { kernel = kernel.dev + "/lib/modules/${kernel.modDirVersion}/build";
+          hash = if (kernel.configfile.structuredConfig ? MODULE_SIG_HASH)
+            then kernel.configfile.structuredConfig.MODULE_SIG_HASH.freeform else ""; }; }
+      ../os-specific/linux/kernel/sign-module.sh;
+
     acpi_call = callPackage ../os-specific/linux/acpi-call {};
 
     akvcam = callPackage ../os-specific/linux/akvcam {
@@ -19257,10 +19264,10 @@ in
 
   mmc-utils = callPackage ../os-specific/linux/mmc-utils { };
 
-  aggregateModules = modules:
+  aggregateModules = autoModuleSignHook: modules:
     callPackage ../os-specific/linux/kmod/aggregator.nix {
       inherit (buildPackages) kmod;
-      inherit modules;
+      inherit modules autoModuleSignHook;
     };
 
   multipart-parser-c = callPackage ../development/libraries/multipart-parser-c { };
