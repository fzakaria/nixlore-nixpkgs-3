From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] wip'
Date: Fri, 10 Nov 2017 02:23:14 +0000
Message-ID: <31463.patch.338fc229903b@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/338fc229903b567b92b86ba79af1ac1fb27c4fe3
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/config.nix      | 25 +++++++++++++------
 pkgs/os-specific/linux/kernel/generic.nix     |  4 ++-
 .../linux/kernel/manual-config.nix            |  4 +--
 3 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index 63a827fcd67d..13c2f8087196 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -1,16 +1,20 @@
 {
   stdenv
 , lib
+# , config
 # , buildRoot
 # , srcRoot
 , ignoreConfigErrors, version
 # , kernelConfig
+, config, configCross ?null
+, kernelPatches
 , runCommand
+, kernel
 , perl, hostPlatform
 , ...
 }:
 
-with import lib.nix;
+# with import lib.nix;
 /*
 
 # TODO we should be able to generate standalone config and config on the go
@@ -62,16 +66,19 @@ let
         map ({extraConfig ? "", ...}: extraConfig) kernelPatches;
     in lib.concatStringsSep "\n" ([baseConfig] ++ configFromPatches);
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
     inherit ignoreConfigErrors;
     name = "linux-config-${version}";
 
+
+    # Runs generate-config
+    # my $pid = open2(\*IN, \*OUT, "make -C $ENV{SRC} O=$wd config SHELL=bash ARCH=$ENV{ARCH}");
     generateConfig = ./generate-config.pl;
 
     # string that will be echoed to kernel-config file
     # writeFile
     # echo "$kernelConfig" > kernel-config
-    kernelConfig = kernelConfigFun config kernel-patches;
+    kernelConfig = kernelConfigFun config kernelPatches;
 
     nativeBuildInputs = [ perl ];
 
@@ -111,24 +118,28 @@ stdenv.mkDerivation {
   '';
 
     prePatch = kernel.prePatch + patchKconfig;
+    # inherit (kernel) src patches preUnpack;
     inherit (kernel) src patches preUnpack;
 
     # TODO replace with config.nix buildPhase
+    # add a cd ?
     buildPhase =  buildConfigCommands;
+
+    # need to be in srcRoot before launching this !
     buildConfigCommands = ''
-      # cd $buildRoot
+      cd $buildRoot
       set -x
 
       # Get a basic config file for later refinement with $generateConfig.
-      make O=$buildRoot $kernelBaseConfig ARCH=$arch
-      # make -C ../$sourceRoot O=$PWD $kernelBaseConfig ARCH=$arch
+      # make O=$buildRoot $kernelBaseConfig ARCH=$arch
+      make -C ../$sourceRoot O=$PWD $kernelBaseConfig ARCH=$arch
 
       # Create the config file.
       echo "generating kernel configuration..."
       echo "$kernelConfig" > kernel-config
       # TODO SRC ?
       DEBUG=1 ARCH=$arch KERNEL_CONFIG=kernel-config AUTO_MODULES=$autoModules \
-           PREFER_BUILTIN=$preferBuiltin SRC=. perl -w $generateConfig
+           PREFER_BUILTIN=$preferBuiltin SRC=. perl -w ${generateConfig}
     '';
 
     installPhase = "mv $buildRoot/.config $out";
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5a3b78226751..40db581676f9 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -59,8 +59,9 @@ let
     configDrv = callPackage ./config.nix {
     inherit ignoreConfigErrors;
 
-    inherit version src kernelPatches stdenv;
+    inherit version src kernelPatches stdenv config;
     # modDirVersion
+    inherit kernel;
     };
 
   # TODO moved it
@@ -86,6 +87,7 @@ let
     # TODO fix later
     # crossConfigfile = configfile.crossDrv or configfile;
 
+    # erase parent config ???!
     config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
 
     crossConfig = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 176de797ddf7..63e40db3d1de 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -137,9 +137,10 @@ let
     configurePhase = let
 
         # if configfile is valid file
-        linkConfig = if (configfile) then ''
+        linkConfig = if (configfile != null) then ''
           ln -sv ${configfile} $buildRoot/.config
         '' else
+        # TODO la le kernel config n est pas genere
         configDrv.buildConfigCommands
         # ''
         #   # TODO generate CONFIG !!!
@@ -163,7 +164,6 @@ let
         +
         ''
 
-        # ln -sv ${configfile} $buildRoot/.config
 
         # reads the existing .config file and prompts the user for options in
         # the current kernel source that are not found in the file.
