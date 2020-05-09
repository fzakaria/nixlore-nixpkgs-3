From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] autoModuleSignHook: move to kernel.moduleBuildDependencies
Date: Sat, 09 May 2020 20:26:17 +0000
Message-ID: <87426.patch.b589a764c8fc@nixpkgs.nixlore.dev>
In-Reply-To: <87426@nixpkgs.nixlore.dev>
References: <87426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87426/commits/b589a764c8fc4eba71b53e58e86222a4b292c4b6
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bbswitch/default.nix     | 4 ++--
 pkgs/os-specific/linux/kernel/generic.nix       | 9 +++++++++
 pkgs/os-specific/linux/kernel/manual-config.nix | 5 ++++-
 pkgs/os-specific/linux/nvidia-x11/generic.nix   | 4 ++--
 pkgs/os-specific/linux/zfs/default.nix          | 4 ++--
 pkgs/top-level/all-packages.nix                 | 9 +--------
 6 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
index 501911d9a85b..837906fb5549 100644
--- a/pkgs/os-specific/linux/bbswitch/default.nix
+++ b/pkgs/os-specific/linux/bbswitch/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, kernel, runtimeShell, autoModuleSignHook }:
+{ lib, stdenv, fetchurl, fetchpatch, kernel, runtimeShell }:
 
 let
   baseName = "bbswitch";
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     })
   ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ autoModuleSignHook ];
+  nativeBuildInputs = kernel.moduleBuildDependencies;
 
   hardeningDisable = [ "pic" ];
 
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index dd3050a93eef..1dea3f14a69f 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -7,6 +7,7 @@
 , libmpc ? null
 , mpfr ? null
 , stdenv
+, makeSetupHook
 
 , # The kernel source tarball.
   src
@@ -176,6 +177,14 @@ let
     inherit version modDirVersion src kernelPatches randstructSeed stdenv extraMeta configfile;
 
     config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
+    extraModuleBuildDependencies = [
+      (makeSetupHook
+        { substitutions =
+          { kernel = kernel.dev + "/lib/modules/${modDirVersion}/build";
+            hash = if (configfile.structuredConfig ? MODULE_SIG_HASH)
+              then configfile.structuredConfig.MODULE_SIG_HASH.freeform else ""; }; }
+        ./sign-module.sh)
+    ];
   };
 
   passthru = {
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index e1d4c731af6a..47c3e5023c82 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -32,6 +32,8 @@ in {
   # Custom seed used for CONFIG_GCC_PLUGIN_RANDSTRUCT if enabled. This is
   # automatically extended with extra per-version and per-config values.
   randstructSeed ? "",
+  # Extra moduleBuildDependencies
+  extraModuleBuildDependencies ? [],
   # Use defaultMeta // extraMeta
   extraMeta ? {},
 
@@ -52,7 +54,8 @@ let
     hasAttr getAttr optional optionals optionalString optionalAttrs maintainers platforms;
 
   # Dependencies that are required to build kernel modules
-  moduleBuildDependencies = optional (stdenv.lib.versionAtLeast version "4.14") libelf;
+  moduleBuildDependencies = optional (stdenv.lib.versionAtLeast version "4.14") libelf
+    ++ extraModuleBuildDependencies;
 
   installkernel = writeTextFile { name = "installkernel"; executable=true; text = ''
     #!${stdenv.shell} -e
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index f5fb7715eae2..1587ad06bc30 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -17,7 +17,7 @@
 }@args:
 
 { lib, stdenv, callPackage, pkgs, pkgsi686Linux, fetchurl
-, kernel ? null, perl, nukeReferences, autoModuleSignHook
+, kernel ? null, perl, nukeReferences
 , # Whether to build the libraries only (i.e. not the kernel module or
   # nvidia-settings).  Used to support 32-bit binaries on 64-bit
   # Linux.
@@ -82,7 +82,7 @@ let
     libPath32 = optionalString i686bundled (libPathFor pkgsi686Linux);
 
     nativeBuildInputs = [ perl nukeReferences ]
-      ++ optionals (!libsOnly) (kernel.moduleBuildDependencies ++ [ autoModuleSignHook ]);
+      ++ optionals (!libsOnly) kernel.moduleBuildDependencies;
 
     disallowedReferences = optional (!libsOnly) [ kernel.dev ];
 
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 77ab6ceb9b37..59719922987b 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -12,7 +12,7 @@
 , pkgconfig
 
 # Kernel dependencies
-, kernel ? null, autoModuleSignHook ? null
+, kernel ? null
 , enablePython ? true
 }:
 
@@ -90,7 +90,7 @@ let
       '';
 
       nativeBuildInputs = [ autoreconfHook269 nukeReferences ]
-        ++ optionals buildKernel (kernel.moduleBuildDependencies ++ [ perl autoModuleSignHook ])
+        ++ optionals buildKernel (kernel.moduleBuildDependencies ++ [ perl ])
         ++ optional buildUser pkgconfig;
       buildInputs = optionals buildUser [ zlib libuuid attr libtirpc ]
         ++ optional buildUser openssl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad8cad3b62e2..b080f3d3b819 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18840,13 +18840,6 @@ in
     inherit (kernel) isXen isZen isHardened isLibre;
     inherit (kernel) kernelOlder kernelAtLeast;
 
-    autoModuleSignHook = makeSetupHook
-      { substitutions =
-        { kernel = kernel.dev + "/lib/modules/${kernel.modDirVersion}/build";
-          hash = if (kernel.configfile.structuredConfig ? MODULE_SIG_HASH)
-            then kernel.configfile.structuredConfig.MODULE_SIG_HASH.freeform else ""; }; }
-      ../os-specific/linux/kernel/sign-module.sh;
-
     # Obsolete aliases (these packages do not depend on the kernel).
     inherit (pkgs) odp-dpdk pktgen; # added 2018-05
 
@@ -19031,7 +19024,7 @@ in
 
     inherit (callPackages ../os-specific/linux/zfs {
       configFile = "kernel";
-      inherit kernel autoModuleSignHook;
+      inherit kernel;
      }) zfsStable zfsUnstable;
 
      zfs = zfsStable;
