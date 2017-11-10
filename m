From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] wip
Date: Fri, 10 Nov 2017 02:23:10 +0000
Message-ID: <31463.patch.c2818dfc0783@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/c2818dfc07830c1d04238195500db231d7d01953
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/config.nix        | 11 ++++++++---
 pkgs/os-specific/linux/kernel/generic.nix       |  8 ++------
 pkgs/os-specific/linux/kernel/manual-config.nix |  3 ++-
 3 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index eaea2ffe914c..d5b30ac43699 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -20,6 +20,11 @@
         sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
   '';
 
+  kernelConfigFun = baseConfig: kernelPatches:
+    let
+      configFromPatches =
+        map ({extraConfig ? "", ...}: extraConfig) kernelPatches;
+    in lib.concatStringsSep "\n" ([baseConfig] ++ configFromPatches);
 
   #
   buildKernelConfig = arch: autoModules: ''
@@ -35,12 +40,11 @@
            PREFER_BUILTIN=$preferBuiltin SRC=../$sourceRoot perl -w $generateConfig
     '';
 
-}
 # TODO we should be able to generate standalone config and config on the go
 # => we need functions with module etc
 # espcially we need a bash builder
 # TODO have a standalone
-   stdenv.mkDerivation {
+   kernelConfig = stdenv.mkDerivation {
     inherit ignoreConfigErrors;
     name = "linux-config-${version}";
 
@@ -93,6 +97,7 @@
     installPhase = "mv .config $out";
 
     enableParallelBuilding = true;
-  }
+  };
 
+}
 
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 324410d4e743..cefc7b73ccd9 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -51,14 +51,10 @@ let
   config = configWithPlatform stdenv.platform;
   configCross = configWithPlatform hostPlatform.platform;
 
-  kernelConfigFun = baseConfig:
-    let
-      configFromPatches =
-        map ({extraConfig ? "", ...}: extraConfig) kernelPatches;
-    in lib.concatStringsSep "\n" ([baseConfig] ++ configFromPatches);
 
   # TODO moved it
-  # configfile = callPackage
+  # callPackage ./config.nix {};
+  configfile = (import ./config.nix);
 
     # TODO le transformer plutot en
   kernel = buildLinux {
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 9a894c90e245..1c4dc745ff54 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -298,7 +298,8 @@ stdenv.mkDerivation ((drvAttrs config stdenv.platform (kernelPatches ++ nativeKe
   makeFlags = commonMakeFlags ++ [
     "ARCH=${stdenv.platform.kernelArch}"
   ]
-  # ++ stdenv.lib.optional enableParallelBuilding "-j${cfg.buildCores}";
+  # {cfg.buildCores}
+  ++ stdenv.lib.optional enableParallelBuilding "-j4"
     # cfg.buildCores # TODO set
     ;
 
