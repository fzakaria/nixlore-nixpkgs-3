From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/88] nixos/tests/blivet: Add libblockdev subtest
Date: Sun, 25 Dec 2016 06:10:16 +0000
Message-ID: <21403.patch.8fcd2ed52634@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/8fcd2ed526349f4354959c36d893eeee8285e2e1
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes a lot of cruft that has accumulated during my previous
tries to get the tests working. After several tries (several revisions
of libblockdev and blivet) now the libblockdev tests succeed so we can
finally move over to get blivet working.

Right now the blivet subtest is commented out entirely because it will
fail to evaluate. First we need to refactor blivet and its tests and
then we need to refactor the whole NixOS test with both sutests so
they're as DRY as possible.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/release.nix      |   2 +-
 nixos/tests/blivet.nix | 209 +++++++++++++++++++++++++++--------------
 2 files changed, 140 insertions(+), 71 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index ebfe14fe649b..83398b5b40bd 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -216,7 +216,7 @@ in rec {
   # ‘nix-build tests/login.nix -A result’.
   tests.avahi = callTest tests/avahi.nix {};
   tests.bittorrent = callTest tests/bittorrent.nix {};
-  tests.blivet = callTest tests/blivet.nix {};
+  tests.blivet = callSubTests tests/blivet.nix {};
   tests.boot = callSubTests tests/boot.nix {};
   tests.boot-stage1 = callTest tests/boot-stage1.nix {};
   tests.cadvisor = hydraJob (import tests/cadvisor.nix { system = "x86_64-linux"; });
diff --git a/nixos/tests/blivet.nix b/nixos/tests/blivet.nix
index 2adc2ee1eeea..6b6961532094 100644
--- a/nixos/tests/blivet.nix
+++ b/nixos/tests/blivet.nix
@@ -1,87 +1,156 @@
-import ./make-test.nix ({ pkgs, ... }: with pkgs.python2Packages; rec {
-  name = "blivet";
-  meta = with pkgs.stdenv.lib.maintainers; {
-    maintainers = [ aszlig ];
-  };
+{ system ? builtins.currentSystem }:
 
-  machine = {
-    environment.systemPackages = [ pkgs.python blivet mock ];
-    boot.supportedFilesystems = [ "btrfs" "jfs" "reiserfs" "xfs" ];
-    virtualisation.memorySize = 768;
-  };
+with import ../lib/testing.nix { inherit system; };
+with import ../lib/qemu-flags.nix;
+with pkgs.lib;
 
-  debugBlivet       = false;
-  debugProgramCalls = false;
+let
+  usePythonPackages = pkgs.python3Packages;
 
-  pythonTestRunner = pkgs.writeText "run-blivet-tests.py" ''
-    import sys
-    import logging
+  mkTestEnvVar = deps: name: { prepend ? "", append ? "" }: let
+    contentFile = pkgs.stdenv.mkDerivation {
+      name = "test-env-var-${name}";
+      buildInputs = deps;
+      buildCommand = "echo \"\$${name}\" > \"$out\"";
+    };
+  in "${name}=\"${prepend}$(< \"${contentFile}\")${append}\"";
 
-    from unittest import TestLoader
-    from unittest.runner import TextTestRunner
+  mkTestEnvVars = vars: deps:
+    concatStringsSep " " (mapAttrsToList (mkTestEnvVar deps) vars);
 
-    ${pkgs.lib.optionalString debugProgramCalls ''
-      blivet_program_log = logging.getLogger("program")
-      blivet_program_log.setLevel(logging.DEBUG)
-      blivet_program_log.addHandler(logging.StreamHandler(sys.stderr))
-    ''}
+  interpreter = usePythonPackages.python.interpreter;
 
-    ${pkgs.lib.optionalString debugBlivet ''
-      blivet_log = logging.getLogger("blivet")
-      blivet_log.setLevel(logging.DEBUG)
-      blivet_log.addHandler(logging.StreamHandler(sys.stderr))
-    ''}
+  runTestPython = vars: deps: "${mkTestEnvVars vars deps} \"${interpreter}\"";
 
-    runner = TextTestRunner(verbosity=2, failfast=False, buffer=False)
-    result = runner.run(TestLoader().discover('tests/', pattern='*_test.py'))
-    sys.exit(not result.wasSuccessful())
+  defaultEnv = {
+    PYTHONPATH.prepend = ".:";
+    LD_LIBRARY_PATH = {};
+    GI_TYPELIB_PATH = {};
+  };
+
+  extractTests = drv: dir: ''
+    cp -Rd "${drv.overrideDerivation (const {
+      phases = [ "unpackPhase" "patchPhase" "installPhase" ];
+      installPhase = ''
+        mkdir "$out"
+        cp -Rd "${dir}" "$out/${dir}"
+      '';
+    })}/${dir}" .
   '';
 
-  blivetTest = pkgs.writeScript "blivet-test.sh" ''
+  commonMachine = {
+    boot.kernelModules = [
+      "dm-bufio"
+      "dm-cache"
+      "dm-cache-cleaner"
+      "dm-cache-mq"
+      "dm-mirror"
+      "dm-multipath"
+      "dm-persistent-data"
+      "dm-raid"
+      "dm-snapshot"
+      "dm-thin-pool"
+      "zram"
+    ];
+    boot.supportedFilesystems = [ "btrfs" "jfs" "reiserfs" "xfs" ];
+    virtualisation.memorySize = 768;
+    virtualisation.emptyDiskImages = [ 10240 ];
+    fileSystems."/scratch" = {
+      device = "/dev/vdb";
+      fsType = "ext4";
+      autoFormat = true;
+    };
+  };
+
+  writeTestScript = commands: pkgs.writeScript "run-tests.sh" ''
     #!${pkgs.stdenv.shell} -e
 
     # Use the hosts temporary directory, because we have a tmpfs within the VM
     # and we don't want to increase the memory size of the VM for no reason.
-    mkdir -p /tmp/xchg/bigtmp
-    TMPDIR=/tmp/xchg/bigtmp
+    mkdir -p /scratch/tmp
+    TMPDIR=/scratch/tmp
     export TMPDIR
 
-    cp -Rd "${blivet.src}/tests" .
-
-    # Skip SELinux tests
-    rm -f tests/formats_test/selinux_test.py
-
-    # Race conditions in growing/shrinking during resync
-    rm -f tests/devicelibs_test/mdraid_*
-
-    # Deactivate small BTRFS device test, because it fails with newer btrfsprogs
-    sed -i -e '/^class *BTRFSAsRootTestCase3(/,/^[^ ]/ {
-      /^class *BTRFSAsRootTestCase3(/d
-      /^$/d
-      /^ /d
-    }' tests/devicelibs_test/btrfs_test.py
-
-    # How on earth can these tests ever work even upstream? O_o
-    sed -i -e '/def testDiskChunk[12]/,/^ *[^ ]/{n; s/^ */&return # /}' \
-      tests/partitioning_test.py
-
-    # fix hardcoded temporary directory
-    sed -i \
-      -e '1i import tempfile' \
-      -e 's|_STORE_FILE_PATH = .*|_STORE_FILE_PATH = tempfile.gettempdir()|' \
-      -e 's|DEFAULT_STORE_SIZE = .*|DEFAULT_STORE_SIZE = 409600|' \
-      tests/loopbackedtestcase.py
-
-    PYTHONPATH=".:$(< "${pkgs.stdenv.mkDerivation {
-      name = "blivet-pythonpath";
-      buildInputs = [ blivet mock ];
-      buildCommand = "echo \"$PYTHONPATH\" > \"$out\"";
-    }}")" python "${pythonTestRunner}"
-  '';
+    # Tests are put into the current working directory so let's make sure we are
+    # actually using the additional disk instead of the tmpfs.
+    cd /scratch
 
-  testScript = ''
-    $machine->waitForUnit("multi-user.target");
-    $machine->succeed("${blivetTest}");
-    $machine->execute("rm -rf /tmp/xchg/bigtmp");
+    ${commands}
   '';
-})
+
+in {
+  /*
+  blivet = makeTest rec {
+    name = "blivet";
+    meta.maintainers = [ pkgs.stdenv.lib.maintainers.aszlig ];
+
+    machine = commonMachine;
+
+    debugBlivet       = false;
+    debugProgramCalls = false;
+
+    blivetTestRunner = pkgs.writeText "run-blivet-tests.py" ''
+      import sys
+      import logging
+
+      from unittest import TestLoader
+      from unittest.runner import TextTestRunner
+
+      ${pkgs.lib.optionalString debugProgramCalls ''
+        blivet_program_log = logging.getLogger("program")
+        blivet_program_log.setLevel(logging.DEBUG)
+        blivet_program_log.addHandler(logging.StreamHandler(sys.stderr))
+      ''}
+
+      ${pkgs.lib.optionalString debugBlivet ''
+        blivet_log = logging.getLogger("blivet")
+        blivet_log.setLevel(logging.DEBUG)
+        blivet_log.addHandler(logging.StreamHandler(sys.stderr))
+      ''}
+
+      runner = TextTestRunner(verbosity=2, failfast=False, buffer=False)
+      result = runner.run(TestLoader().discover('tests/', pattern='*_test.py'))
+      sys.exit(not result.wasSuccessful())
+    '';
+
+    blivetDeps = with usePythonPackages; [ blivet mock six ];
+
+    blivetTest = writeTestScript ''
+      ${extractTests usePythonPackages.blivet "tests"}
+      ${runTestPython defaultEnv blivetDeps} "${blivetTestRunner}"
+    '';
+
+    testScript = ''
+      $machine->waitForUnit("multi-user.target");
+      $machine->succeed("p
+      ${runTestPython defaultEnv} "${blivetTestRunner}"
+      ${blivetTest}");
+      $machine->execute("rm -rf /tmp/xchg/bigtmp");
+    '';
+  };
+  */
+
+  libblockdev = makeTest rec {
+    name = "libblockdev";
+    meta.maintainers = [ pkgs.stdenv.lib.maintainers.aszlig ];
+
+    machine = { config, pkgs, ... }: {
+      imports = [ commonMachine ];
+      environment.systemPackages = [
+        # For generating test escrow certificates
+        pkgs.nssTools
+        # While libblockdev is linked against volume_key, the tests require
+        # the 'volume_key' to be in PATH.
+        pkgs.volume_key
+      ];
+    };
+
+    testScript = ''
+      $machine->waitForUnit("multi-user.target");
+      $machine->succeed("${writeTestScript ''
+        ${runTestPython defaultEnv [ pkgs.libblockdev ]} \
+          -m unittest discover -v -s ${pkgs.libblockdev.tests}/ -p '*_test.py'
+      ''}");
+    '';
+  };
+}
