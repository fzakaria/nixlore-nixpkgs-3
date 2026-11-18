From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/swap-file: init
Date: Wed, 18 Nov 2026 16:55:20 +0000
Message-ID: <589996.patch.605e06a8d9e7@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996/commits/605e06a8d9e7e1e4da20cc148ecfaf53548cfff6
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118165520.O1W7Fq2ECwb8IhH7DzhEEBMQ4DPYIEIJIGVFt8U7HWU@z>

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/swap-file.nix | 62 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 nixos/tests/swap-file.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fda076cce748..0dca420f8e3d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1786,6 +1786,7 @@ in
     inherit lib runTest;
   };
   svnserve = runTest ./svnserve.nix;
+  swap-file = runTest ./swap-file.nix;
   swap-file-btrfs = runTest ./swap-file-btrfs.nix;
   swap-file-fallocate = runTest ./swap-file-fallocate.nix;
   swap-partition = runTest ./swap-partition.nix;
diff --git a/nixos/tests/swap-file.nix b/nixos/tests/swap-file.nix
new file mode 100644
index 000000000000..35c00cedbafb
--- /dev/null
+++ b/nixos/tests/swap-file.nix
@@ -0,0 +1,62 @@
+{ lib, ... }:
+{
+  name = "swap-file";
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
+        }
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit('var-swapfile.swap')
+    # Ensure the swap file creation script ran to completion without failing when creating the swap file
+    machine.fail("systemctl is-failed --quiet mkswap-var-swapfile.service")
+    machine.succeed("journalctl -b -u mkswap-var-swapfile.service | grep 'Creating swap file using dd'")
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
