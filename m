From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/88] nixos/tests/blivet: Refactor test runner
Date: Sun, 25 Dec 2016 06:10:18 +0000
Message-ID: <21403.patch.108ba655a2f7@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/108ba655a2f79fa1a012442de94d3d10cdc4ae9d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, this gets rid of all the copying of the test sources by
providing them via a separate output directly from the corresponding
packages.

This also simplifies the way we retrieve environment variables needed
for running the tests. Previously we used one derivation for every
environment variable, the latter being defined in an attrset so we can
make customizations.

We no longer need these customizations, especially because libblockdev
and blivet are both rhinstaller projects and pretty much have the same
testing setup.

So now we gather these variables in one derivation and also do not fetch
LD_LIBRARY_PATH anymore, because all of the library path references are
built into the corresponding libraries.

I'm also no longer using "with pkgs.lib;" for the whole expression to
make sure we can catch eval errors very early on (my Vim config does
"nix-instantiate --parse" when writing the file).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/blivet.nix                        | 217 +++++++-----------
 .../libraries/libblockdev/default.nix         |   4 +-
 .../python-modules/blivet/default.nix         |   5 +
 3 files changed, 94 insertions(+), 132 deletions(-)

diff --git a/nixos/tests/blivet.nix b/nixos/tests/blivet.nix
index 6b6961532094..e5fa676c8be2 100644
--- a/nixos/tests/blivet.nix
+++ b/nixos/tests/blivet.nix
@@ -1,156 +1,111 @@
-{ system ? builtins.currentSystem }:
-
-with import ../lib/testing.nix { inherit system; };
-with import ../lib/qemu-flags.nix;
-with pkgs.lib;
+{ system ? builtins.currentSystem, debug ? false }:
 
 let
-  usePythonPackages = pkgs.python3Packages;
-
-  mkTestEnvVar = deps: name: { prepend ? "", append ? "" }: let
-    contentFile = pkgs.stdenv.mkDerivation {
-      name = "test-env-var-${name}";
-      buildInputs = deps;
-      buildCommand = "echo \"\$${name}\" > \"$out\"";
-    };
-  in "${name}=\"${prepend}$(< \"${contentFile}\")${append}\"";
-
-  mkTestEnvVars = vars: deps:
-    concatStringsSep " " (mapAttrsToList (mkTestEnvVar deps) vars);
-
-  interpreter = usePythonPackages.python.interpreter;
-
-  runTestPython = vars: deps: "${mkTestEnvVars vars deps} \"${interpreter}\"";
-
-  defaultEnv = {
-    PYTHONPATH.prepend = ".:";
-    LD_LIBRARY_PATH = {};
-    GI_TYPELIB_PATH = {};
-  };
-
-  extractTests = drv: dir: ''
-    cp -Rd "${drv.overrideDerivation (const {
-      phases = [ "unpackPhase" "patchPhase" "installPhase" ];
-      installPhase = ''
-        mkdir "$out"
-        cp -Rd "${dir}" "$out/${dir}"
-      '';
-    })}/${dir}" .
-  '';
-
-  commonMachine = {
-    boot.kernelModules = [
-      "dm-bufio"
-      "dm-cache"
-      "dm-cache-cleaner"
-      "dm-cache-mq"
-      "dm-mirror"
-      "dm-multipath"
-      "dm-persistent-data"
-      "dm-raid"
-      "dm-snapshot"
-      "dm-thin-pool"
-      "zram"
-    ];
-    boot.supportedFilesystems = [ "btrfs" "jfs" "reiserfs" "xfs" ];
-    virtualisation.memorySize = 768;
-    virtualisation.emptyDiskImages = [ 10240 ];
-    fileSystems."/scratch" = {
-      device = "/dev/vdb";
-      fsType = "ext4";
-      autoFormat = true;
-    };
-  };
-
-  writeTestScript = commands: pkgs.writeScript "run-tests.sh" ''
-    #!${pkgs.stdenv.shell} -e
-
-    # Use the hosts temporary directory, because we have a tmpfs within the VM
-    # and we don't want to increase the memory size of the VM for no reason.
-    mkdir -p /scratch/tmp
-    TMPDIR=/scratch/tmp
-    export TMPDIR
-
-    # Tests are put into the current working directory so let's make sure we are
-    # actually using the additional disk instead of the tmpfs.
-    cd /scratch
-
-    ${commands}
-  '';
-
-in {
-  /*
-  blivet = makeTest rec {
-    name = "blivet";
-    meta.maintainers = [ pkgs.stdenv.lib.maintainers.aszlig ];
+  inherit (import ../lib/testing.nix { inherit system; }) pkgs makeTest;
+  inherit (pkgs) lib;
 
-    machine = commonMachine;
-
-    debugBlivet       = false;
-    debugProgramCalls = false;
-
-    blivetTestRunner = pkgs.writeText "run-blivet-tests.py" ''
+  mkCommonTest = name: attrs@{ package, ... }: let
+    pythonTestRunner = pkgs.writeText "run-python-tests.py" ''
       import sys
       import logging
 
       from unittest import TestLoader
       from unittest.runner import TextTestRunner
 
-      ${pkgs.lib.optionalString debugProgramCalls ''
-        blivet_program_log = logging.getLogger("program")
-        blivet_program_log.setLevel(logging.DEBUG)
-        blivet_program_log.addHandler(logging.StreamHandler(sys.stderr))
-      ''}
-
-      ${pkgs.lib.optionalString debugBlivet ''
-        blivet_log = logging.getLogger("blivet")
-        blivet_log.setLevel(logging.DEBUG)
-        blivet_log.addHandler(logging.StreamHandler(sys.stderr))
-      ''}
+      ${attrs.extraCode or ""}
 
+      testdir = '${package.tests}/tests/'
+      sys.path.insert(0, '${package.tests}')
       runner = TextTestRunner(verbosity=2, failfast=False, buffer=False)
-      result = runner.run(TestLoader().discover('tests/', pattern='*_test.py'))
+      result = runner.run(TestLoader().discover(testdir, pattern='*_test.py'))
       sys.exit(not result.wasSuccessful())
     '';
 
-    blivetDeps = with usePythonPackages; [ blivet mock six ];
-
-    blivetTest = writeTestScript ''
-      ${extractTests usePythonPackages.blivet "tests"}
-      ${runTestPython defaultEnv blivetDeps} "${blivetTestRunner}"
+    testRunner = let
+      testVars = [ "PYTHONPATH" "GI_TYPELIB_PATH" ];
+      varsRe = lib.concatStringsSep "|" testVars;
+      testEnv = pkgs.runCommand "test-env" {
+        buildInputs = lib.singleton package ++ (attrs.extraDeps or []);
+      } "set | sed -nr -e '/^(${varsRe})/s/^/export /p' > \"$out\"";
+      interpreter = pkgs.python3Packages.python.interpreter;
+    in pkgs.writeScript "run-tests.sh" ''
+      #!${pkgs.stdenv.shell} -e
+
+      # Use the hosts temporary directory, because we have a tmpfs within
+      # the VM and we don't want to increase the memory size of the VM for
+      # no reason.
+      mkdir -p /scratch/tmp
+      TMPDIR=/scratch/tmp
+      export TMPDIR
+
+      # Tests are put into the current working directory so let's make sure
+      # we are actually using the additional disk instead of the tmpfs.
+      cd /scratch
+
+      source ${lib.escapeShellArg testEnv}
+      exec ${lib.escapeShellArg pkgs.python3Packages.python.interpreter} \
+        ${lib.escapeShellArg pythonTestRunner}
     '';
 
+  in makeTest {
+    inherit name;
+
+    machine = {
+      boot.kernelModules = [
+        "dm-bufio"
+        "dm-cache"
+        "dm-cache-cleaner"
+        "dm-cache-mq"
+        "dm-mirror"
+        "dm-multipath"
+        "dm-persistent-data"
+        "dm-raid"
+        "dm-snapshot"
+        "dm-thin-pool"
+        "zram"
+      ];
+      boot.supportedFilesystems = [ "btrfs" "jfs" "reiserfs" "xfs" ];
+      virtualisation.memorySize = 768;
+      virtualisation.emptyDiskImages = [ 10240 ];
+      environment.systemPackages = attrs.extraSystemDeps or [];
+      fileSystems."/scratch" = {
+        device = "/dev/vdb";
+        fsType = "ext4";
+        autoFormat = true;
+      };
+    };
+
     testScript = ''
       $machine->waitForUnit("multi-user.target");
-      $machine->succeed("p
-      ${runTestPython defaultEnv} "${blivetTestRunner}"
-      ${blivetTest}");
-      $machine->execute("rm -rf /tmp/xchg/bigtmp");
+      $machine->succeed("${testRunner}");
     '';
-  };
-  */
 
-  libblockdev = makeTest rec {
-    name = "libblockdev";
     meta.maintainers = [ pkgs.stdenv.lib.maintainers.aszlig ];
+  };
 
-    machine = { config, pkgs, ... }: {
-      imports = [ commonMachine ];
-      environment.systemPackages = [
-        # For generating test escrow certificates
-        pkgs.nssTools
-        # While libblockdev is linked against volume_key, the tests require
-        # the 'volume_key' to be in PATH.
-        pkgs.volume_key
-      ];
-    };
-
-    testScript = ''
-      $machine->waitForUnit("multi-user.target");
-      $machine->succeed("${writeTestScript ''
-        ${runTestPython defaultEnv [ pkgs.libblockdev ]} \
-          -m unittest discover -v -s ${pkgs.libblockdev.tests}/ -p '*_test.py'
-      ''}");
+in {
+  blivet = mkCommonTest "blivet" rec {
+    package = pkgs.python3Packages.blivet;
+    extraDeps = [ pkgs.python3Packages.mock ];
+    extraCode = lib.optionalString debug ''
+      blivet_program_log = logging.getLogger("program")
+      blivet_program_log.setLevel(logging.DEBUG)
+      blivet_program_log.addHandler(logging.StreamHandler(sys.stderr))
+
+      blivet_log = logging.getLogger("blivet")
+      blivet_log.setLevel(logging.DEBUG)
+      blivet_log.addHandler(logging.StreamHandler(sys.stderr))
     '';
   };
+
+  libblockdev = mkCommonTest "libblockdev" rec {
+    package = pkgs.libblockdev;
+    extraSystemDeps = [
+      # For generating test escrow certificates
+      pkgs.nssTools
+      # While libblockdev is linked against volume_key,
+      # the tests require the 'volume_key' to be in PATH.
+      pkgs.volume_key
+    ];
+  };
 }
diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
index 03de231a9e88..ec1966ef93d4 100644
--- a/pkgs/development/libraries/libblockdev/default.nix
+++ b/pkgs/development/libraries/libblockdev/default.nix
@@ -105,7 +105,9 @@ in stdenv.mkDerivation rec {
   postInstall = ''
     sed -i -e 's,^ *sonames *= *,&'"$out/lib/"',' \
       "$out/etc/libblockdev/conf.d/"*
-    cp -Rd tests "$tests"
+
+    mkdir "$tests"
+    cp -Rd tests "$tests/"
   '';
 
   meta = {
diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index 42a7401b09d6..c5f69bd63b6e 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -35,6 +35,11 @@ in buildPythonPackage rec {
     six
   ];
 
+  postInstall = ''
+    mkdir "$tests"
+    cp -Rd tests "$tests/"
+  '';
+
   # Tests are in nixos/tests/blivet.nix.
   doCheck = false;
 
