From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/88] nixos: Add storage module for nixpart
Date: Sun, 25 Dec 2016 06:09:53 +0000
Message-ID: <21403.patch.f0f7869c74c7@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/f0f7869c74c71c2fdc76a9f3658ffe689a81ecdf
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the final version, because I'm not yet sure whether we want
BTRFS as a special option here. Also, we don't check types properly yet.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/module-list.nix   |   1 +
 nixos/modules/tasks/storage.nix | 184 ++++++++++++++++++++++++++++++++
 2 files changed, 185 insertions(+)
 create mode 100644 nixos/modules/tasks/storage.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cd12fe4f9b36..fed8f429ef37 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -612,6 +612,7 @@
   ./tasks/network-interfaces-systemd.nix
   ./tasks/network-interfaces-scripted.nix
   ./tasks/scsi-link-power-management.nix
+  ./tasks/storage.nix
   ./tasks/swraid.nix
   ./tasks/trackpoint.nix
   ./testing/service-runner.nix
diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
new file mode 100644
index 000000000000..b10e56e13eab
--- /dev/null
+++ b/nixos/modules/tasks/storage.nix
@@ -0,0 +1,184 @@
+{ lib, ... }:
+
+with lib;
+
+let
+  sizeType = types.either types.int types.str;
+  deviceType = types.str;
+
+  commonOptions = {
+    grow = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Grow the partition to the remaining size of the target device.
+      '';
+    };
+
+    size = mkOption {
+      type = types.nullOr sizeType;
+      default = null;
+      description = ''
+        Size of the partition either as an integer in megabytes or
+        as a string with a size multiplier suffix (M, G, T, ...).
+      '';
+    };
+
+    before = mkOption {
+      type = types.listOf deviceType;
+      default = [];
+      description = ''
+        List of devices/partitions that will be created
+        after this partition.
+      '';
+    };
+
+    after = mkOption {
+      type = types.listOf deviceType;
+      default = [];
+      description = ''
+        List of devices/partitions that will be created
+        prior to this partition.
+      '';
+    };
+  };
+
+  partitionOptions.options = commonOptions // {
+    targetDevice = mkOption {
+      type = deviceType;
+      description = ''
+        The target device of this partition.
+      '';
+    };
+  };
+
+  mdraidOptions.options = commonOptions // {
+    level = mkOption {
+      type = types.int;
+      default = 1;
+      description = ''
+        RAID level, default is 1 for mirroring.
+      '';
+    };
+
+    devices = mkOption {
+      type = types.listOf deviceType;
+      description = ''
+        List of devices that will be part of this array.
+      '';
+    };
+  };
+
+  volgroupOptions.options = commonOptions // {
+    devices = mkOption {
+      type = types.listOf deviceType;
+      description = ''
+        List of devices that will be part of this volume group.
+      '';
+    };
+  };
+
+  logvolOptions.options = commonOptions // {
+    group = mkOption {
+      type = volgroupType;
+      description = ''
+        The volume group this volume should be part of.
+      '';
+    };
+  };
+
+  btrfsOptions.options = commonOptions // {
+    devices = mkOption {
+      type = types.listOf deviceType;
+      description = ''
+        List of devices that will be part of this BTRFS volume.
+      '';
+    };
+
+    data = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      description = ''
+        RAID level to use for filesystem data.
+      '';
+    };
+
+    metadata = mkOption {
+      type = types.nullOr types.int;
+      default = null;
+      description = ''
+        RAID level to use for filesystem metadata.
+      '';
+    };
+  };
+
+  diskOptions.options = {
+    clear = mkOption {
+      type = types.bool;
+      description = ''
+        Clear the partition table of this device.
+      '';
+    };
+
+    initlabel = mkOption {
+      type = types.bool;
+      description = ''
+        Create a new disk label for this device (implies
+        <option>clear</option>).
+      '';
+    };
+  };
+
+in
+
+{
+  options.storage = {
+    partition = mkOption {
+      type = types.attrsOf (types.submodule partitionOptions);
+      default = {};
+      description = ''
+        Storage configuration for a disk partition.
+      '';
+    };
+
+    mdraid = mkOption {
+      type = types.attrsOf (types.submodule mdraidOptions);
+      default = {};
+      description = ''
+        Storage configuration for a RAID device.
+      '';
+    };
+
+    volgroup = mkOption {
+      type = types.attrsOf (types.submodule volgroupOptions);
+      default = {};
+      description = ''
+        Storage configuration for a LVM volume group.
+      '';
+    };
+
+    logvol = mkOption {
+      type = types.attrsOf (types.submodule logvolOptions);
+      default = {};
+      description = ''
+        Storage configuration for a LVM logical volume.
+      '';
+    };
+
+    btrfs = mkOption {
+      type = types.attrsOf (types.submodule btrfsOptions);
+      default = {};
+      description = ''
+        Storage configuration for a BTRFS volume.
+      '';
+    };
+
+    disk = mkOption {
+      type = types.attrsOf (types.submodule diskOptions);
+      default = {};
+      description = ''
+        Storage configuration for a disk.
+      '';
+    };
+  };
+}
