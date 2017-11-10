From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] fixed callPacakge ?
Date: Fri, 10 Nov 2017 02:23:16 +0000
Message-ID: <31463.patch.70f08d0bdc72@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/70f08d0bdc72ae61be75237ce45381ce13993de8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/builder.sh        | 8 ++++++++
 pkgs/os-specific/linux/kernel/config.nix        | 6 ++++--
 pkgs/os-specific/linux/kernel/generic.nix       | 4 ++--
 pkgs/os-specific/linux/kernel/manual-config.nix | 2 +-
 4 files changed, 15 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/builder.sh

diff --git a/pkgs/os-specific/linux/kernel/builder.sh b/pkgs/os-specific/linux/kernel/builder.sh
new file mode 100644
index 000000000000..44baff1f7dfd
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/builder.sh
@@ -0,0 +1,8 @@
+# TODO testing if that's better
+source $stdenv/setup
+
+# that s how cmake replaces
+# if [ -z "$dontUseCmakeConfigure" -a -z "$configurePhase" ]; then
+#     setOutputFlags=
+#     configurePhase=cmakeConfigurePhase
+# fi
diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index 43358bb84573..cf579f7802f2 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -128,12 +128,14 @@ stdenv.mkDerivation rec {
 
     # need to be in srcRoot before launching this !
     buildConfigCommands = ''
-      cd $buildRoot
       set -x
+      echo $PWD
+      cd $buildRoot
 
       # Get a basic config file for later refinement with $generateConfig.
       # make O=$buildRoot $kernelBaseConfig ARCH=$arch
-      make -C ../$sourceRoot O=$buildRoot $kernelBaseConfig ARCH=$arch
+      # /$sourceRoot
+      make -C .. O=$buildRoot $kernelBaseConfig ARCH=$arch
 
       # Create the config file.
       echo "generating kernel configuration..."
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 40db581676f9..cf9d6571564d 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -30,7 +30,7 @@
 , ignoreConfigErrors ? stdenv.platform.name != "pc"
 , extraMeta ? {}
 , hostPlatform
-, callPackage
+# , callPackage
 , ...
 } @ args:
 
@@ -56,7 +56,7 @@ let
   config = configWithPlatform stdenv.platform;
   configCross = configWithPlatform hostPlatform.platform;
 
-    configDrv = callPackage ./config.nix {
+    configDrv = stdenv.lib.callPackage ./config.nix {
     inherit ignoreConfigErrors;
 
     inherit version src kernelPatches stdenv config;
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 63e40db3d1de..3433dc6c0a1d 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -153,9 +153,9 @@ let
           # we should be in $sourceRoot
           # assume we are in the $sourceRoot folder
           # echo "buildRoot is not set"
-          echo "buildRoot is not set"
           mkdir build
           export buildRoot="$PWD/build"
+          echo "buildRoot was not set, now is $buildRoot"
         # fi
         runHook preConfigure
         ''
