From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] it still does an unpack for the config
Date: Fri, 10 Nov 2017 02:23:11 +0000
Message-ID: <31463.patch.8e7296d9763b@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/8e7296d9763bf3a4917976c22eadfa0237bdb71a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

===========
En gros on a linux_mptcp = callPackage generic.nix (linux_mptcp.nix)
generic.nix fait appel a buildLinux qui est defini dans manual-config.nix
generic.nix importe aussi kernelPlatform: import ./common-config.nix

extraConfig (optional) is a string specifying extra options to be concatenated to the kernel configuration file (.config)
===========

kernelPatches is a set of
  bridge_stp_helper =
    { name = "bridge-stp-helper";
      patch = ./bridge-stp-helper.patch;
    };

'make oldconfig' It reads the existing .config file and prompts the user for options in the current kernel source that are not found in the file. This is useful when taking an existing configuration and moving it to a new kernel

configfile est un chemin vers le fichier au format '.config' tandis que 'config'
  pcBase = {
    name = "pc";
    kernelHeadersBaseConfig = "defconfig";
    kernelBaseConfig = "defconfig";
    # Build whatever possible as a module, if not stated in the extra config.
    kernelAutoModules = true;
    kernelTarget = "bzImage";
  };

  pc64 = pcBase // { kernelArch = "x86_64"; };

 kernelTargets

    kernelExtraConfig =
      ''
        # Ubi for the mtd
        MTD_UBI y
        UBIFS_FS y
        UBIFS_FS_XATTR y
        UBIFS_FS_ADVANCED_COMPR y
        UBIFS_FS_LZO y
        UBIFS_FS_ZLIB y
        UBIFS_FS_DEBUG n
      '';

dans la phase de build du noyau
make -C ../$sourceRoot O=$PWD $kernelBaseConfig ARCH=$arch

warning: dumping very large path (> 256 MiB); this may run out of memory

 Using .. as source for kernel
---
 pkgs/os-specific/linux/kernel/config.nix      |  4 +-
 pkgs/os-specific/linux/kernel/generic.nix     |  3 +-
 pkgs/os-specific/linux/kernel/linux-mptcp.nix |  1 +
 .../linux/kernel/manual-config.nix            | 42 +++++++------------
 4 files changed, 22 insertions(+), 28 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index d5b30ac43699..4887c022883f 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -20,6 +20,8 @@
         sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
   '';
 
+
+  # generates
   kernelConfigFun = baseConfig: kernelPatches:
     let
       configFromPatches =
@@ -44,7 +46,7 @@
 # => we need functions with module etc
 # espcially we need a bash builder
 # TODO have a standalone
-   kernelConfig = stdenv.mkDerivation {
+   kernelConfigDrv = stdenv.mkDerivation {
     inherit ignoreConfigErrors;
     name = "linux-config-${version}";
 
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index cefc7b73ccd9..858c77557207 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -6,7 +6,7 @@
 , # The kernel version.
   version
 
-, # Overrides to the kernel config.
+, # Appended verbatim to kernel .config
   extraConfig ? ""
 
 , # The version number used for the module directory
@@ -54,6 +54,7 @@ let
 
   # TODO moved it
   # callPackage ./config.nix {};
+  # configfile = stdenv.mkDerivation {
   configfile = (import ./config.nix);
 
     # TODO le transformer plutot en
diff --git a/pkgs/os-specific/linux/kernel/linux-mptcp.nix b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
index 92b202100a63..5c4266b6a72c 100644
--- a/pkgs/os-specific/linux/kernel/linux-mptcp.nix
+++ b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
@@ -1,5 +1,6 @@
 { stdenv, hostPlatform, fetchFromGitHub, perl, buildLinux, ... } @ args:
 
+# ~ linux_mptcp = callPackage generic.nix (linux_mptcp.nix)
 import ./generic.nix (rec {
   mptcpVersion = "0.93";
   modDirVersion = "4.9.60";
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 1c4dc745ff54..1cf14b50b8e5 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,3 +1,4 @@
+# defines buildLinux
 { runCommand, nettools, bc, perl, gmp, libmpc, mpfr, kmod, openssl
 , libelf ? null
 , utillinux ? null
@@ -16,6 +17,7 @@ let
     done < "${configfile}"
     echo "}" >> $out
   '').outPath;
+  confHelpers = import ./config.nix;
 in {
   # Allow overriding stdenv on each buildLinux call
   stdenv,
@@ -37,8 +39,8 @@ in {
   crossConfigfile ? configfile,
   # Manually specified nixexpr representing the config
   # If unspecified, this will be autodetected from the .config
-  # config ? stdenv.lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
-  config ? null,
+  config ? stdenv.lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
+  # config ? null,
   # Cross-compiling config
   crossConfig ? if allowImportFromDerivation then (readConfig crossConfigfile) else config,
   # Whether to utilize the controversial import-from-derivation feature to parse the config
@@ -94,10 +96,10 @@ let
       inherit src;
 
       # why this
-      # preUnpack = ''
+      preUnpack = ''
       #   mkdir build
       #   export buildRoot="$PWD/build"
-      # '';
+      '';
       autoModules = stdenv.platform.kernelAutoModules;
       preferBuiltin = stdenv.platform.kernelPreferBuiltin or false;
       arch = stdenv.platform.kernelArch;
@@ -111,41 +113,28 @@ let
             sed -i "$mf" -e 's|/usr/bin/||g ; s|/bin/||g ; s|/sbin/||g'
         done
         sed -i Makefile -e 's|= depmod|= ${kmod}/bin/depmod|'
-      '' +
-      # Patch kconfig to print "###" after every question so that
-      # generate-config.pl from the generic builder can answer them.
       ''
-        sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
-      '';
+      # if no configfile set then it means we have to generate it on the go
+      + stdenv.lib.optionalString (configfile == null) confHelpers.patchKconfig;
 
       # imported from generic.nix
-    buildConfigPhase = ''
-
-      echo "buildRoot  set to $buildRoot"
-      cd $buildRoot
 
-      # Get a basic config file for later refinement with $generateConfig.
-      make -C ../$sourceRoot O=$PWD ${kernelBaseConfig} ARCH=$arch
-
-      # Create the config file.
-      echo "generating kernel configuration..."
-      echo "$kernelConfig" > kernel-config
-      DEBUG=1 ARCH=$arch KERNEL_CONFIG=kernel-config AUTO_MODULES=$autoModules \
-           PREFER_BUILTIN=$preferBuiltin SRC=../$sourceRoot perl -w $generateConfig
-    '';
-
-    preConfigure = buildConfigPhase;
+    # preConfigure = buildConfigPhase;
 
       configurePhase = ''
-        if [ -z "$buildRoot" ]; then
+        # if [ -z "$buildRoot" ]; then
 
+          # we should be in $sourceRoot
           # assume we are in the $sourceRoot folder
+          # echo "buildRoot is not set"
           echo "buildRoot is not set"
           mkdir build
           export buildRoot="$PWD/build"
-        fi
+        # fi
         runHook preConfigure
 
+        # reads the existing .config file and prompts the user for options in
+        # the current kernel source that are not found in the file.
         make $makeFlags "''${makeFlagsArray[@]}" oldconfig
         runHook postConfigure
 
@@ -294,6 +283,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKe
   # concatenated from drvAttrs
   # configurePhase = ''
   #   '';
+  # TODO add an output for the config ?
 
   makeFlags = commonMakeFlags ++ [
     "ARCH=${stdenv.platform.kernelArch}"
