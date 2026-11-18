From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/swap-file-fallocate: init
Date: Wed, 18 Nov 2026 16:55:19 +0000
Message-ID: <589996.patch.bcfe57e6e6eb@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996/commits/bcfe57e6e6eb0d917727f9492af4fbe1d63c9b5a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118165519.d39Co0oOj_papXF4LcZV1rZEhg7y-ATaa3i_jGY5CJk@z>

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/swap-file-fallocate.nix | 63 +++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/tests/swap-file-fallocate.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..fda076cce748 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1787,6 +1787,7 @@ in
   };
   svnserve = runTest ./svnserve.nix;
   swap-file-btrfs = runTest ./swap-file-btrfs.nix;
+  swap-file-fallocate = runTest ./swap-file-fallocate.nix;
   swap-partition = runTest ./swap-partition.nix;
   swap-random-encryption = runTest ./swap-random-encryption.nix;
   swapspace = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./swapspace.nix { };
diff --git a/nixos/tests/swap-file-fallocate.nix b/nixos/tests/swap-file-fallocate.nix
new file mode 100644
index 000000000000..4d5f8b71850a
--- /dev/null
+++ b/nixos/tests/swap-file-fallocate.nix
@@ -0,0 +1,63 @@
+{ lib, ... }:
+{
+  name = "swap-file-fallocate";
+
+  meta.maintainers = with lib.maintainers; [ EpicEric ];
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useDefaultFilesystems = false;
+
+      virtualisation.rootDevice = "/dev/vda1";
+
+      boot.initrd.systemd = {
+        repart = {
+          enable = true;
+          device = "/dev/vda";
+          empty = "allow";
+        };
+      };
+      systemd.repart.partitions = {
+        "00-root" = {
+          Type = "linux-generic";
+          Format = "ext4";
+          Label = "root";
+        };
+      };
+
+      virtualisation.fileSystems = {
+        "/" = {
+          device = "/dev/disk/by-label/root";
+          fsType = "ext4";
+        };
+      };
+
+      swapDevices = [
+        {
+          device = "/var/swapfile";
+          size = 10; # 10MiB.
+          allocationMethod = "fallocate";
+        }
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit('var-swapfile.swap')
+    # Ensure the swap file creation script ran to completion without failing when creating the swap file
+    machine.fail("systemctl is-failed --quiet mkswap-var-swapfile.service")
+    machine.succeed("journalctl -b -u mkswap-var-swapfile.service | grep 'Creating swap file using fallocate'")
+    machine.succeed("stat --format=%s /var/swapfile | grep 10485760")
+    # First run. Auto creation.
+    machine.succeed("swapon --show | grep /var/swapfile")
+
+    machine.shutdown()
+    machine.start()
+
+    # Second run. Use it as-is.
+    machine.wait_for_unit('var-swapfile.swap')
+    # Ensure the swap file creation script ran to completion without failing when the swap file already exists
+    machine.fail("systemctl is-failed --quiet mkswap-var-swapfile.service")
+    machine.succeed("swapon --show | grep /var/swapfile")
+  '';
+}
