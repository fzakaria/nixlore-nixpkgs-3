From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/88] nixos/storage: Add options for matching disks
Date: Sun, 25 Dec 2016 06:10:46 +0000
Message-ID: <21403.patch.0b656c0c5508@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/0b656c0c550836a2489114c6ff6047e32482600a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is preliminary because this needs to be properly type-constrained
and with a fallback to the device name.

Also I'm not yet sure whether we should create match.script via the
NixOS module system or within nixpart.

But before deciding on this, the current implementation at least serves
the purpose of documentation. Even though quite a bit is subject to
change the documentation on the individual matchers will still largely
apply.

However what's is going to be changed is how we're going to handle the
"match" option. Do we want it to be an additional submodule or do we
want it to be like it is now?

With the current state however it's a bit ugly because on one side we
allow multiple matchers but on the other side we don't allow the same
matcher to apply more than once.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix |  27 +-----
 nixos/modules/tasks/storage/disk.nix    | 118 ++++++++++++++++++++++++
 2 files changed, 119 insertions(+), 26 deletions(-)
 create mode 100644 nixos/modules/tasks/storage/disk.nix

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 10b7d94a6457..5c3f47a66bab 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -121,36 +121,11 @@ let
     };
   };
 
-  diskOptions = { config, ... }: {
-    options = {
-      clear = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Clear the partition table of this device.
-        '';
-      };
-
-      initlabel = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Create a new disk label for this device (implies
-          <option>clear</option>).
-        '';
-      };
-    };
-
-    config = lib.mkIf config.initlabel {
-      clear = true;
-    };
-  };
-
   deviceTypes = {
     disk = {
       description = "disk";
       isContainer = true;
-      options = diskOptions;
+      options = import ./disk.nix;
     };
     partition = {
       description = "disk partition";
diff --git a/nixos/modules/tasks/storage/disk.nix b/nixos/modules/tasks/storage/disk.nix
new file mode 100644
index 000000000000..89533dfa0884
--- /dev/null
+++ b/nixos/modules/tasks/storage/disk.nix
@@ -0,0 +1,118 @@
+{ lib, config, ... }:
+
+let
+  inherit (lib) types mkOption;
+
+  matchers = {
+    id.desc = "device ID";
+    id.devPath = "/dev/disk/by-id";
+    id.example = "ata-XY33445566AB_C123DE4F";
+
+    label.desc = "filesystem label";
+    label.devPath = "/dev/disk/by-label";
+    label.example = "nixos";
+
+    name.desc = "name";
+    name.devPath = "/dev";
+    name.example = "sda";
+
+    path.desc = "path";
+    path.example = "/srv/disk.img";
+
+    sysfsPath.desc = "sysfs path";
+    sysfsPath.example = "/sys/devices/pci0000:00/0000:00:00.0/ata1/host0/"
+                      + "target0:0:0/0:0:0:0/block/vda";
+
+    uuid.desc = "device UUID";
+    uuid.devPath = "/dev/disk/by-uuid";
+    uuid.example = "12345678-90ab-cdef-1234-567890abcdef";
+  };
+
+  mkMatcherOption = { desc, devPath ? null, example }: let
+    devPathDesc = " (commonly found in <filename>${devPath}/*</filename>)";
+    maybeDevPath = lib.optionalString (devPath != null) devPathDesc;
+  in mkOption {
+    type = types.nullOr types.str;
+    default = null;
+    inherit example;
+    description = "Match based on the ${desc}${maybeDevPath}.";
+  };
+
+in {
+  options = {
+    clear = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Clear the partition table of this device.
+      '';
+    };
+
+    initlabel = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Create a new disk label for this device (implies
+        <option>clear</option>).
+      '';
+    };
+
+    match = {
+      physicalPos = mkOption {
+        type = types.nullOr (types.addCheck types.int (p: p > 0));
+        default = null;
+        example = 1;
+        description = ''
+          Match physical devices based on the position of the kernel's device
+          enumeration. Virtual devices such as <literal>/dev/loop0</literal>
+          are excluded from this.
+
+          The position is 1-indexed, thus the first device found is position
+          <literal>1</literal>.
+        '';
+      };
+
+      script = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        example = ''
+          # Match on the first path that includes the disk specification name.
+          ls -1 /dev/*''${disk}*
+          # Match on Nth device found in /dev/sd*, where N is the integer
+          # within the disk's specification name.
+          ls -1 /dev/sd* | tail -n+''${disk//[^0-9]}
+        '';
+        description = ''
+          Match based on the shell script lines set here.
+
+          The script is expected to echo the full path of the matching device
+          to stdout. Only the first line is accepted and consecutive lines are
+          ignored.
+
+          Within the scripts scope there is a <varname>$disk</varname> variable
+          which is the name of the disk specification. For example if the disk
+          to be matched is defined as <option>storage.disk.foo.*</option> the
+          <varname>$disk</varname> variable would be set to
+          <literal>foo</literal>.
+
+          In addition the script is run within bash and has coreutils, sed and
+          util-linux in <envar>PATH</envar>, everything else needs to be
+          explicitly referenced using absolute paths.
+        '';
+      };
+
+      allowIncomplete = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Allow to match an incomplete device, like for example a degraded RAID
+          array.
+        '';
+      };
+    } // lib.mapAttrs (lib.const mkMatcherOption) matchers;
+  };
+
+  config = lib.mkIf config.initlabel {
+    clear = true;
+  };
+}
