From: "Andrey Albershteyn" <aalbersh@kernel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/xfstests: introduce
Date: Tue, 15 Dec 2026 16:21:23 +0000
Message-ID: <602837.patch.c69aaed2db40@nixpkgs.nixlore.dev>
In-Reply-To: <602837@nixpkgs.nixlore.dev>
References: <602837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602837/commits/c69aaed2db4011e7ab94343fc8b3e372102c4ff2
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce very basic test for xfstests. The test boots a VM and runs a
signle generic/001 test.
---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/xfstests.nix             | 30 ++++++++++++++++++++
 pkgs/by-name/xf/xfstests/package.nix | 42 ++++++++++++++++------------
 3 files changed, 55 insertions(+), 18 deletions(-)
 create mode 100644 nixos/tests/xfstests.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 048bac7fe2ec..8874ea7d0e87 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2081,6 +2081,7 @@ in
   xautolock = runTest ./xautolock.nix;
   xfce = runTest ./xfce.nix;
   xfce-wayland = runTest ./xfce-wayland.nix;
+  xfstests = runTest ./xfstests.nix;
   xinetd = runTest ./xinetd.nix;
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
diff --git a/nixos/tests/xfstests.nix b/nixos/tests/xfstests.nix
new file mode 100644
index 000000000000..b36857802141
--- /dev/null
+++ b/nixos/tests/xfstests.nix
@@ -0,0 +1,30 @@
+{ lib, ... }: {
+  name = "xfstests";
+  meta.maintainers = with lib.maintainers; [ alberand ];
+
+  nodes.machine = { pkgs, ... }: {
+    environment.systemPackages = [ pkgs.xfstests ];
+    # Creates /dev/vdb (TEST_DEV) and /dev/vdc (SCRATCH_DEV)
+    virtualisation.emptyDiskImages = [
+      1024
+      1024
+    ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    # Format the two virtual block devices
+    machine.succeed("mkfs.ext4 -F /dev/vdb")
+    machine.succeed("mkfs.ext4 -F /dev/vdc")
+
+    # Create mountpoints and run a fast smoke test (e.g. generic/001)
+    machine.succeed("mkdir -p /mnt/{test,scratch}")
+    machine.succeed(
+        "TEST_DEV=/dev/vdb TEST_DIR=/mnt/test "
+        "SCRATCH_DEV=/dev/vdc SCRATCH_MNT=/mnt/scratch "
+        "RESULT_BASE=/root/results FSTYP=ext4 "
+        "xfstests-check generic/001"
+    )
+  '';
+}
diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index f4787c466d14..ae569455e34f 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  nixosTests,
   acl,
   attr,
   autoconf,
@@ -168,24 +169,29 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix MANPATH : ${lib.makeSearchPathOutput "man" "share/man" runtimeDeps}
     '';
 
-  passthru.updateScript = writeShellScript "update-xfstests" ''
-    set -euo pipefail
-    export PATH=${
-      lib.makeBinPath [
-        coreutils
-        gitMinimal
-        gawk
-        nix-update
-      ]
-    }:$PATH
-    VERSION="$(git ls-remote --tags --refs https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git \
-      | awk '{ print $2 }' \
-      | grep '^refs/tags/v' \
-      | sed 's|^refs/tags/v||' \
-      | sort -V \
-      | tail -n1)"
-    exec nix-update --version "$VERSION" xfstests "$@"
-  '';
+  passthru = {
+    tests = {
+      vm-ext4 = nixosTests.xfstests;
+    };
+    updateScript = writeShellScript "update-xfstests" ''
+      set -euo pipefail
+      export PATH=${
+        lib.makeBinPath [
+          coreutils
+          gitMinimal
+          gawk
+          nix-update
+        ]
+      }:$PATH
+      VERSION="$(git ls-remote --tags --refs https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git \
+        | awk '{ print $2 }' \
+        | grep '^refs/tags/v' \
+        | sed 's|^refs/tags/v||' \
+        | sort -V \
+        | tail -n1)"
+      exec nix-update --version "$VERSION" xfstests "$@"
+    '';
+  };
 
   meta = {
     description = "Torture test suite for filesystems";
