From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Kinda works but ignores the custom platform because it is to be used for crossplatform comiplation only
Date: Fri, 10 Nov 2017 02:23:17 +0000
Message-ID: <31463.patch.dda2528f76d9@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/dda2528f76d9d9df0d1d9a3e8a5ca34e2d47023d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/config.nix        |  6 ++++--
 pkgs/os-specific/linux/kernel/generic.nix       |  5 +++--
 pkgs/os-specific/linux/kernel/manual-config.nix | 10 +++++-----
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index cf579f7802f2..e5dc9460aa3f 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation rec {
       echo $PWD
       cd $buildRoot
 
-      # Get a basic config file for later refinement with $generateConfig.
+      # Get a basic config file for later refinement with $ generateConfig.
       # make O=$buildRoot $kernelBaseConfig ARCH=$arch
       # /$sourceRoot
       make -C .. O=$buildRoot $kernelBaseConfig ARCH=$arch
@@ -142,7 +142,9 @@ stdenv.mkDerivation rec {
       echo "${kernelConfig}" > $buildRoot/kernel-config
       echo "Printing kernel config"
       # TODO SRC ?
-      DEBUG=1 ARCH=$arch KERNEL_CONFIG=$buildRoot/kernel-config AUTO_MODULES=$autoModules \
+      DEBUG=1 ARCH=$arch KERNEL_CONFIG=$buildRoot/kernel-config \
+        AUTO_MODULES=${builtins.toString autoModules} \
+           ignoreConfigErrors=${builtins.toString ignoreConfigErrors} \
            PREFER_BUILTIN=$preferBuiltin SRC=. BUILD_FOLDER=$buildRoot perl -w ${generateConfig}
     '';
 
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index cf9d6571564d..05672caf96d1 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -30,7 +30,8 @@
 , ignoreConfigErrors ? stdenv.platform.name != "pc"
 , extraMeta ? {}
 , hostPlatform
-# , callPackage
+, callPackage
+# , pkgs
 , ...
 } @ args:
 
@@ -56,7 +57,7 @@ let
   config = configWithPlatform stdenv.platform;
   configCross = configWithPlatform hostPlatform.platform;
 
-    configDrv = stdenv.lib.callPackage ./config.nix {
+    configDrv = callPackage ./config.nix {
     inherit ignoreConfigErrors;
 
     inherit version src kernelPatches stdenv config;
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 3433dc6c0a1d..269e9117f654 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,9 +1,9 @@
 # defines buildLinux, aka returns a function
-{ runCommand, nettools, bc, perl, gmp, libmpc, mpfr, kmod, openssl
+{ runCommand, stdenv, nettools, bc, perl, gmp, libmpc, mpfr, kmod, openssl
 , libelf ? null
 , utillinux ? null
 , writeTextFile, ubootTools
-callPackage
+# , callPackage
 , hostPlatform
 }:
 
@@ -18,7 +18,7 @@ let
   #   done < "${configfile}"
   #   echo "}" >> $out
   # '').outPath;
-  confHelpers = callPackage ./config.nix {};
+  confHelpers = stdenv.lib.callPackage ./config.nix {};
 in {
   # Allow overriding stdenv on each buildLinux call
   stdenv,
@@ -215,7 +215,7 @@ let
         unlink $out/lib/modules/${modDirVersion}/source
 
         mkdir -p $dev/lib/modules/${modDirVersion}/build
-        cp -dpR ../$sourceRoot $dev/lib/modules/${modDirVersion}/source
+        cp -dpR .. $dev/lib/modules/${modDirVersion}/source
         cd $dev/lib/modules/${modDirVersion}/source
 
         cp $buildRoot/{.config,Module.symvers} $dev/lib/modules/${modDirVersion}/build
@@ -321,7 +321,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKe
     "ARCH=${stdenv.platform.kernelArch}"
   ]
   # {cfg.buildCores}
-  ++ stdenv.lib.optional enableParallelBuilding "-j4"
+  # ++ stdenv.lib.optional enableParallelBuilding "-j4"
     # cfg.buildCores # TODO set
     ;
 
