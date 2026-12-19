From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/qemu-vm-disk-interface: init
Date: Sat, 19 Dec 2026 14:16:47 +0000
Message-ID: <604676.patch.44d652b469ab@nixpkgs.nixlore.dev>
In-Reply-To: <604676@nixpkgs.nixlore.dev>
References: <604676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604676/commits/44d652b469ab267a6ccd8bf306da3c425d7b4241
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity 1.5.3 (Gemini Neon)
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/qemu-vm-disk-interface.nix | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 nixos/tests/qemu-vm-disk-interface.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7216c7e31aa2..df1b725b43b3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1601,6 +1601,7 @@ in
   qbittorrent = runTest ./qbittorrent.nix;
   qboot = runTestOn [ "x86_64-linux" "i686-linux" ] ./qboot.nix;
   qemu-firmware = runTestOn [ "x86_64-linux" ] ./qemu-firmware.nix;
+  qemu-vm-disk-interface = runTest ./qemu-vm-disk-interface.nix;
   qemu-vm-external-disk-image = runTest ./qemu-vm-external-disk-image.nix;
   qemu-vm-restrictnetwork = runTest ./qemu-vm-restrictnetwork.nix;
   qemu-vm-shared-directories = runTest ./qemu-vm-shared-directories.nix;
diff --git a/nixos/tests/qemu-vm-disk-interface.nix b/nixos/tests/qemu-vm-disk-interface.nix
new file mode 100644
index 000000000000..a0e6ce6bd643
--- /dev/null
+++ b/nixos/tests/qemu-vm-disk-interface.nix
@@ -0,0 +1,25 @@
+{ lib, ... }:
+{
+  name = "qemu-vm-disk-interface";
+
+  meta.maintainers = with lib.maintainers; [ tomfitzhenry ];
+
+  nodes.ahci = {
+    virtualisation.qemu.diskInterface = "ahci";
+    virtualisation.emptyDiskImages = [ 16 ];
+    # Test that qemu-vm adds the AHCI initrd modules itself.
+    boot.initrd.includeDefaultModules = false;
+  };
+
+  testScript = ''
+    ahci.wait_for_unit("multi-user.target")
+
+    with subtest("root disk is attached via AHCI"):
+        ahci.succeed("test -b /dev/disk/by-id/ata-QEMU_HARDDISK_root")
+        ahci.fail("test -e /dev/disk/by-id/virtio-root")
+
+    with subtest("multiple AHCI disks are attached"):
+        ahci.succeed("test -b /dev/sda")
+        ahci.succeed("test -b /dev/sdb")
+  '';
+}
