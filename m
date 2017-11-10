From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] TODO generate config if configfile set to null
Date: Fri, 10 Nov 2017 02:23:12 +0000
Message-ID: <31463.patch.ab67f6b6e85c@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463/commits/ab67f6b6e85c4cb9c026a7bde77ff3a8507ddb56
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/config.nix      | 85 ++++++++++++-------
 .../linux/kernel/generate-config.pl           |  6 +-
 pkgs/os-specific/linux/kernel/generic.nix     | 30 +++++--
 pkgs/os-specific/linux/kernel/lib.nix         | 63 ++++++++++++++
 pkgs/os-specific/linux/kernel/linux-mptcp.nix |  4 +-
 .../linux/kernel/manual-config.nix            | 56 ++++++++----
 6 files changed, 190 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/lib.nix

diff --git a/pkgs/os-specific/linux/kernel/config.nix b/pkgs/os-specific/linux/kernel/config.nix
index 4887c022883f..28f7a91f8242 100644
--- a/pkgs/os-specific/linux/kernel/config.nix
+++ b/pkgs/os-specific/linux/kernel/config.nix
@@ -1,9 +1,37 @@
-# {stdenv
+{
+  stdenv
+, lib
 # , buildRoot
 # , srcRoot
-# }:
-{
-  # runCommand = name: env: buildCommand:
+, ignoreConfigErrors, version
+# , kernelConfig
+, runCommand
+, perl, hostPlatform
+, ...
+}:
+
+with import lib.nix;
+/*
+
+# TODO we should be able to generate standalone config and config on the go
+# => we need functions with module etc
+# espcially we need a bash builder
+# TODO have a standalone
+# etait defini dans generic.nix
+
+There variables are exported to be used by the generate-config.pl script, see the buildPhase
+debug
+autoModules
+preferBuiltin
+ignoreConfigErrors
+kernel_config
+
+kernel-config is a file
+
+TODO doesn t need to be a derviation ?
+*/
+let
+
   readConfig = configfile: import (runCommand "config.nix" {} ''
     echo "{" > "$out"
     while IFS='=' read key val; do
@@ -14,53 +42,46 @@
     echo "}" >> $out
   '').outPath;
 
+  # RENAME to 'load'
+  convertKernelConfigToJson = readConfig;
+
   patchKconfig = ''
         # Patch kconfig to print "###" after every question so that
         # generate-config.pl from the generic builder can answer them.
         sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
   '';
 
-
-  # generates
+  # generates functor
+  #
   kernelConfigFun = baseConfig: kernelPatches:
     let
       configFromPatches =
         map ({extraConfig ? "", ...}: extraConfig) kernelPatches;
     in lib.concatStringsSep "\n" ([baseConfig] ++ configFromPatches);
-
-  #
-  buildKernelConfig = arch: autoModules: ''
-      cd $buildRoot
-
-      # Get a basic config file for later refinement with $generateConfig.
-      make -C ../$sourceRoot O=$PWD $kernelBaseConfig ARCH=$arch
-
-      # Create the config file.
-      echo "generating kernel configuration..."
-      echo "$kernelConfig" > kernel-config
-      DEBUG=1 ARCH=$arch KERNEL_CONFIG=kernel-config AUTO_MODULES=$autoModules \
-           PREFER_BUILTIN=$preferBuiltin SRC=../$sourceRoot perl -w $generateConfig
-    '';
-
-# TODO we should be able to generate standalone config and config on the go
-# => we need functions with module etc
-# espcially we need a bash builder
-# TODO have a standalone
-   kernelConfigDrv = stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
     inherit ignoreConfigErrors;
     name = "linux-config-${version}";
 
     generateConfig = ./generate-config.pl;
 
-    kernelConfig = kernelConfigFun config;
+    # string that will be echoed to kernel-config file
+    # writeFile
+    # echo "$kernelConfig" > kernel-config
+    kernelConfig = kernelConfigFun config kernel-patches;
 
     nativeBuildInputs = [ perl ];
 
     platformName = stdenv.platform.name;
+
+    # sthg like "defconfig"
     kernelBaseConfig = stdenv.platform.kernelBaseConfig;
+
+    # e.g. "bzImage"
     kernelTarget = stdenv.platform.kernelTarget;
     autoModules = stdenv.platform.kernelAutoModules;
     preferBuiltin = stdenv.platform.kernelPreferBuiltin or false;
+    # kernel ARCH
     arch = stdenv.platform.kernelArch;
 
     crossAttrs = let
@@ -80,9 +101,16 @@
         inherit (kernel.crossDrv) src patches preUnpack;
       };
 
+    patchKconfig = ''
+        # Patch kconfig to print "###" after every question so that
+        # generate-config.pl from the generic builder can answer them.
+        sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
+  '';
+
     prePatch = kernel.prePatch + patchKconfig;
     inherit (kernel) src patches preUnpack;
 
+    # TODO replace with config.nix buildPhase
     buildPhase = ''
       cd $buildRoot
 
@@ -99,7 +127,4 @@
     installPhase = "mv .config $out";
 
     enableParallelBuilding = true;
-  };
-
 }
-
diff --git a/pkgs/os-specific/linux/kernel/generate-config.pl b/pkgs/os-specific/linux/kernel/generate-config.pl
index 5bce3af94293..da62520cbcd8 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.pl
+++ b/pkgs/os-specific/linux/kernel/generate-config.pl
@@ -15,10 +15,12 @@ use Cwd;
 
 my $wd = getcwd;
 
+# exported via nix
 my $debug = $ENV{'DEBUG'};
 my $autoModules = $ENV{'AUTO_MODULES'};
 my $preferBuiltin = $ENV{'PREFER_BUILTIN'};
-    
+my $ignoreConfigErrors = $ENV{'ignoreConfigErrors'};
+
 $SIG{PIPE} = 'IGNORE';
 
 # Read the answers.
@@ -137,7 +139,7 @@ while (<CONFIG>) {
 close CONFIG;
 
 foreach my $name (sort (keys %answers)) {
-    my $f = $requiredAnswers{$name} && $ENV{'ignoreConfigErrors'} ne "1"
+    my $f = $requiredAnswers{$name} && $ignoreConfigErrors ne "1"
         ? sub { die "error: " . $_[0]; } : sub { warn "warning: " . $_[0]; };
     &$f("unused option: $name\n") unless defined $config{$name};
     &$f("option not set correctly: $name (wanted '$answers{$name}', got '$config{$name}')\n")
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 858c77557207..5a3b78226751 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -6,6 +6,10 @@
 , # The kernel version.
   version
 
+, # path to a .config file (or its content ?)
+  # if it s null we generate it
+  configfilename ? null
+
 , # Appended verbatim to kernel .config
   extraConfig ? ""
 
@@ -26,8 +30,9 @@
 , ignoreConfigErrors ? stdenv.platform.name != "pc"
 , extraMeta ? {}
 , hostPlatform
+, callPackage
 , ...
-}:
+} @ args:
 
 assert stdenv.isLinux;
 
@@ -51,20 +56,35 @@ let
   config = configWithPlatform stdenv.platform;
   configCross = configWithPlatform hostPlatform.platform;
 
+    configDrv = callPackage ./config.nix {
+    inherit ignoreConfigErrors;
+
+    inherit version src kernelPatches stdenv;
+    # modDirVersion
+    };
 
   # TODO moved it
   # callPackage ./config.nix {};
   # configfile = stdenv.mkDerivation {
-  configfile = (import ./config.nix);
+  # configfile = (import ./config.nix);
 
     # TODO le transformer plutot en
   kernel = buildLinux {
+    # TODO args
     inherit version modDirVersion src kernelPatches stdenv;
+    # inherit ignoreConfigErrors;
+    inherit configDrv;
+
+    # configfile = configfile.nativeDrv or configfile;
+    # configfile = configfile.nativeDrv or configfile;
+
+    # this is really configfilename
+    # configfile = if configfilename then configfilename else (callPackage ./config.nix {});
+    configfile = null;
 
-    configfile = configfile.nativeDrv or configfile;
-    # configfile = null;
 
-    crossConfigfile = configfile.crossDrv or configfile;
+    # TODO fix later
+    # crossConfigfile = configfile.crossDrv or configfile;
 
     config = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
 
diff --git a/pkgs/os-specific/linux/kernel/lib.nix b/pkgs/os-specific/linux/kernel/lib.nix
new file mode 100644
index 000000000000..23918a47f47c
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/lib.nix
@@ -0,0 +1,63 @@
+# this should be
+#
+{
+  stdenv
+, lib
+# , buildRoot
+# , srcRoot
+# , ignoreConfigErrors: version, kernelConfig, runCommand
+, version
+, runCommand
+}:
+rec {
+  # runCommand = name: env: buildCommand:
+  /* generate a file config.nix with {
+      key=val;
+    }
+    from a kernel .config file passed as "configfile"
+    key#CONFIG_ removes "CONFIG_" prefix
+    */
+  readConfig = configfile: import (runCommand "config.nix" {} ''
+    echo "{" > "$out"
+    while IFS='=' read key val; do
+      [ "x''${key#CONFIG_}" != "x$key" ] || continue
+      no_firstquote="''${val#\"}";
+      echo '  "'"$key"'" = "'"''${no_firstquote%\"}"'";' >> "$out"
+    done < "${configfile}"
+    echo "}" >> $out
+  '').outPath;
+
+  # RENAME to 'load'
+  convertKernelConfigToJson = readConfig;
+
+  patchKconfig = ''
+        # Patch kconfig to print "###" after every question so that
+        # generate-config.pl from the generic builder can answer them.
+        sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
+  '';
+
+  # generates functor
+  #
+  kernelConfigFun = baseConfig: kernelPatches:
+    let
+      configFromPatches =
+        map ({extraConfig ? "", ...}: extraConfig) kernelPatches;
+    in lib.concatStringsSep "\n" ([baseConfig] ++ configFromPatches);
+
+  # TODO check bash variables exist -u
+  buildKernelConfig = arch: autoModules: ''
+      # cd $buildRoot
+
+      # Get a basic config file for later refinement with $generateConfig.
+      # make -C ../$sourceRoot O=$PWD $kernelBaseConfig ARCH=$arch
+      make -C .. O=$PWD $kernelBaseConfig ARCH=$arch
+
+      # Create the config file.
+      echo "generating kernel configuration..."
+      echo "$kernelConfig" > kernel-config
+      DEBUG=1 ARCH=$arch KERNEL_CONFIG=kernel-config AUTO_MODULES=$autoModules \
+           PREFER_BUILTIN=$preferBuiltin SRC=../$sourceRoot perl -w $generateConfig
+    '';
+}
+
+
diff --git a/pkgs/os-specific/linux/kernel/linux-mptcp.nix b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
index 5c4266b6a72c..d5d7d59748dc 100644
--- a/pkgs/os-specific/linux/kernel/linux-mptcp.nix
+++ b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
@@ -1,4 +1,4 @@
-{ stdenv, hostPlatform, fetchFromGitHub, perl, buildLinux, ... } @ args:
+{ stdenv, callPackage, hostPlatform, fetchFromGitHub, perl, buildLinux, ... } @ args:
 
 # ~ linux_mptcp = callPackage generic.nix (linux_mptcp.nix)
 import ./generic.nix (rec {
@@ -44,4 +44,4 @@ import ./generic.nix (rec {
     TCP_CONG_BALIA m
 
   '' + (args.extraConfig or "");
-} // args // (args.argsOverride or {}))
+} // removeAttrs args ["extraConfig"])
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 1cf14b50b8e5..7f80664bcfc7 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,23 +1,24 @@
-# defines buildLinux
+# defines buildLinux, aka returns a function
 { runCommand, nettools, bc, perl, gmp, libmpc, mpfr, kmod, openssl
 , libelf ? null
 , utillinux ? null
 , writeTextFile, ubootTools
+callPackage
 , hostPlatform
 }:
 
 let
   # TODO import from config
-  readConfig = configfile: import (runCommand "config.nix" {} ''
-    echo "{" > "$out"
-    while IFS='=' read key val; do
-      [ "x''${key#CONFIG_}" != "x$key" ] || continue
-      no_firstquote="''${val#\"}";
-      echo '  "'"$key"'" = "'"''${no_firstquote%\"}"'";' >> "$out"
-    done < "${configfile}"
-    echo "}" >> $out
-  '').outPath;
-  confHelpers = import ./config.nix;
+  # readConfig = configfile: import (runCommand "config.nix" {} ''
+  #   echo "{" > "$out"
+  #   while IFS='=' read key val; do
+  #     [ "x''${key#CONFIG_}" != "x$key" ] || continue
+  #     no_firstquote="''${val#\"}";
+  #     echo '  "'"$key"'" = "'"''${no_firstquote%\"}"'";' >> "$out"
+  #   done < "${configfile}"
+  #   echo "}" >> $out
+  # '').outPath;
+  confHelpers = callPackage ./config.nix {};
 in {
   # Allow overriding stdenv on each buildLinux call
   stdenv,
@@ -33,16 +34,20 @@ in {
   nativeKernelPatches ? [],
   # Patches for cross compiling only
   crossKernelPatches ? [],
+  # ignoreConfigErrors,
+  # NEW pass a set with config inside
+  configDrv,
   # The native kernel .config file
+  # TODO if null, generate it from  readFile configDrv
   configfile,
   # The cross kernel .config file
   crossConfigfile ? configfile,
   # Manually specified nixexpr representing the config
   # If unspecified, this will be autodetected from the .config
-  config ? stdenv.lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
+  config ? stdenv.lib.optionalAttrs allowImportFromDerivation (confHelpers.readConfig configfile),
   # config ? null,
   # Cross-compiling config
-  crossConfig ? if allowImportFromDerivation then (readConfig crossConfigfile) else config,
+  crossConfig ? if allowImportFromDerivation then (confHelpers.readConfig crossConfigfile) else config,
   # Whether to utilize the controversial import-from-derivation feature to parse the config
   allowImportFromDerivation ? false
 }:
@@ -95,6 +100,9 @@ let
 
       inherit src;
 
+      # to help debug
+      # inherit config crossConfig;
+
       # why this
       preUnpack = ''
       #   mkdir build
@@ -115,13 +123,24 @@ let
         sed -i Makefile -e 's|= depmod|= ${kmod}/bin/depmod|'
       ''
       # if no configfile set then it means we have to generate it on the go
-      + stdenv.lib.optionalString (configfile == null) confHelpers.patchKconfig;
+      # configfile == null
+      # configfile.patchKconfig
+      # + stdenv.lib.optionalString (true) confHelpers.patchKconfig;
+      + stdenv.lib.optionalString (true) configDrv.patchKconfig;
 
       # imported from generic.nix
 
     # preConfigure = buildConfigPhase;
 
-      configurePhase = ''
+    configurePhase = let
+
+        # if configfile is valid file
+        linkConfig = if (true) then ''ln -sv ${configfile} $buildRoot/.config
+        '' else ''
+          # TODO generate CONFIG !!!
+          '';
+
+      in ''
         # if [ -z "$buildRoot" ]; then
 
           # we should be in $sourceRoot
@@ -132,6 +151,13 @@ let
           export buildRoot="$PWD/build"
         # fi
         runHook preConfigure
+        ''
+        +
+        linkConfig
+        +
+        ''
+
+        # ln -sv ${configfile} $buildRoot/.config
 
         # reads the existing .config file and prompts the user for options in
         # the current kernel source that are not found in the file.
