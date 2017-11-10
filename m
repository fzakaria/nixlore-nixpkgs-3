From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] Wouldn't it be simpler to:
Date: Fri, 10 Nov 2017 02:23:13 +0000
Message-ID: <31463.patch.452d9ecd97d2@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/452d9ecd97d29d071e1e27b0b5ebd650413d9f2e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- merge config/kernel and have a stopAtConfig boolean ?
- override src of config ?
- have 2 different configs ? embedded/inplace
---
 pkgs/os-specific/linux/kernel/config.nix        | 17 ++++++++++++-----
 pkgs/os-specific/linux/kernel/manual-config.nix | 14 ++++++++++----
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index 28f7a91f8242..63a827fcd67d 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -29,6 +29,9 @@ kernel_config
 kernel-config is a file
 
 TODO doesn t need to be a derviation ?
+can 't we justr override the source or split into two derivations:
+- standalone
+- embedded
 */
 let
 
@@ -111,20 +114,24 @@ stdenv.mkDerivation {
     inherit (kernel) src patches preUnpack;
 
     # TODO replace with config.nix buildPhase
-    buildPhase = ''
-      cd $buildRoot
+    buildPhase =  buildConfigCommands;
+    buildConfigCommands = ''
+      # cd $buildRoot
+      set -x
 
       # Get a basic config file for later refinement with $generateConfig.
-      make -C ../$sourceRoot O=$PWD $kernelBaseConfig ARCH=$arch
+      make O=$buildRoot $kernelBaseConfig ARCH=$arch
+      # make -C ../$sourceRoot O=$PWD $kernelBaseConfig ARCH=$arch
 
       # Create the config file.
       echo "generating kernel configuration..."
       echo "$kernelConfig" > kernel-config
+      # TODO SRC ?
       DEBUG=1 ARCH=$arch KERNEL_CONFIG=kernel-config AUTO_MODULES=$autoModules \
-           PREFER_BUILTIN=$preferBuiltin SRC=../$sourceRoot perl -w $generateConfig
+           PREFER_BUILTIN=$preferBuiltin SRC=. perl -w $generateConfig
     '';
 
-    installPhase = "mv .config $out";
+    installPhase = "mv $buildRoot/.config $out";
 
     enableParallelBuilding = true;
 }
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 7f80664bcfc7..176de797ddf7 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -132,13 +132,19 @@ let
 
     # preConfigure = buildConfigPhase;
 
+
+    # we are in $sourceRoot
     configurePhase = let
 
         # if configfile is valid file
-        linkConfig = if (true) then ''ln -sv ${configfile} $buildRoot/.config
-        '' else ''
-          # TODO generate CONFIG !!!
-          '';
+        linkConfig = if (configfile) then ''
+          ln -sv ${configfile} $buildRoot/.config
+        '' else
+        configDrv.buildConfigCommands
+        # ''
+        #   # TODO generate CONFIG !!!
+        #   ''
+          ;
 
       in ''
         # if [ -z "$buildRoot" ]; then
