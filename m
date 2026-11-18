From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/swap-file: init
Date: Wed, 18 Nov 2026 16:55:20 +0000
Message-ID: <589996.patch.2f729ebb7588@nixpkgs.nixlore.dev>
In-Reply-To: <589996@nixpkgs.nixlore.dev>
References: <589996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589996/commits/2f729ebb758831f604fa69bfc41fe044c3fc85ec
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/swap-file.nix | 62 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 nixos/tests/swap-file.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ba2159360dfc..f03148615db1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1762,6 +1762,7 @@ in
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
