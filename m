From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] hostPlatform is not what I expected it is a set that contains a platform entity
Date: Fri, 10 Nov 2017 02:23:19 +0000
Message-ID: <31463.patch.17f41a1ab128@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/17f41a1ab128daef96896058dfa65b842cac0914
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix     |  5 +++--
 pkgs/os-specific/linux/kernel/linux-4.9.nix   |  4 +---
 .../linux/kernel/manual-config.nix            | 22 +++++++++++--------
 3 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 05672caf96d1..f0e7db77ae05 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -54,8 +54,9 @@ let
     features = kernelFeatures; # Ensure we know of all extra patches, etc.
   };
 
-  config = configWithPlatform stdenv.platform;
-  configCross = configWithPlatform hostPlatform.platform;
+  # CARE I modified the line below
+  config = configWithPlatform hostPlatform;
+  configCross = configWithPlatform hostPlatform;
 
     configDrv = callPackage ./config.nix {
     inherit ignoreConfigErrors;
diff --git a/pkgs/os-specific/linux/kernel/linux-4.9.nix b/pkgs/os-specific/linux/kernel/linux-4.9.nix
index 7b57056383bb..15d64ad0db1b 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.9.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.9.nix
@@ -1,11 +1,9 @@
-{ stdenv, hostPlatform, fetchurl, perl, buildLinux, callPackage, ... } @ args:
+{ stdenv, hostPlatform, ignoreConfigErrors ? true, fetchurl, perl, buildLinux, callPackage, ... } @ args:
 
 import ./generic.nix (args // rec {
   version = "4.9.65";
   extraMeta.branch = "4.9";
 
-  ignoreConfigErrors = true;
-
   extraConfig=''
     VIRTIO_PCI y
     VIRTIO_PCI_LEGACY y
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index a0d21ab5cdb9..5c5592e0e46c 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -4,6 +4,8 @@
 , utillinux ? null
 , writeTextFile, ubootTools
 # , callPackage
+
+# in fact this should be a set like https://github.com/NixOS/nixpkgs/issues/24388
 , hostPlatform
 }:
 
@@ -56,6 +58,8 @@ let
   inherit (stdenv.lib)
     hasAttr getAttr optional optionalString optionalAttrs maintainers platforms;
 
+  platform = hostPlatform;
+
   installkernel = writeTextFile { name = "installkernel"; executable=true; text = ''
     #!${stdenv.shell} -e
     mkdir -p $4
@@ -68,7 +72,7 @@ let
     "O=$(buildRoot)"
 
   ] ++ stdenv.lib.optionals (stdenv.platform ? kernelMakeFlags)
-    stdenv.platform.kernelMakeFlags;
+    platform.kernelMakeFlags;
 
   drvAttrs = config_: platform: kernelPatches: configfile:
     let
@@ -107,10 +111,10 @@ let
       preUnpack = ''
       '';
       # HAAAACCKKKKK
-      autoModules = false; # stdenv.platform.kernelAutoModules;
-      preferBuiltin = stdenv.platform.kernelPreferBuiltin or false;
-      arch = stdenv.platform.kernelArch;
-      kernelBaseConfig = stdenv.platform.kernelBaseConfig;
+      autoModules = platform.kernelAutoModules;
+      preferBuiltin = platform.kernelPreferBuiltin or false;
+      arch = platform.kernelArch;
+      kernelBaseConfig = platform.kernelBaseConfig;
 
       patches = map (p: p.patch) kernelPatches;
 
@@ -296,7 +300,7 @@ in
 
 assert stdenv.lib.versionAtLeast version "4.15" -> libelf != null;
 assert stdenv.lib.versionAtLeast version "4.15" -> utillinux != null;
-stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKernelPatches) configfile) // {
+stdenv.mkDerivation ((drvAttrs config platform (kernelPatches ++ nativeKernelPatches) configfile) // {
 # config ? stdenv.lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
 # stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKernelPatches) configfile) // rec {
   name = "linux-${version}";
@@ -304,7 +308,7 @@ stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKe
   enableParallelBuilding = true;
 
   nativeBuildInputs = [ perl bc nettools openssl gmp libmpc mpfr ]
-      ++ optional (stdenv.platform.kernelTarget == "uImage") ubootTools
+      ++ optional (platform.kernelTarget == "uImage") ubootTools
       ++ optional (stdenv.lib.versionAtLeast version "4.15") libelf
       ++ optional (stdenv.lib.versionAtLeast version "4.15") utillinux
       ;
@@ -317,14 +321,14 @@ stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKe
   # TODO add an output for the config ?
 
   makeFlags = commonMakeFlags ++ [
-    "ARCH=${stdenv.platform.kernelArch}"
+    "ARCH=${platform.kernelArch}"
   ]
   # {cfg.buildCores}
   # ++ stdenv.lib.optional enableParallelBuilding "-j4"
     # cfg.buildCores # TODO set
     ;
 
-  karch = stdenv.platform.kernelArch;
+  karch = platform.kernelArch;
 
   crossAttrs = let cp = hostPlatform.platform; in
     (drvAttrs crossConfig cp (kernelPatches ++ crossKernelPatches) crossConfigfile) // {
