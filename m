From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/88] nixos/storage: Integrate storage UUIDs in fs/swaps
Date: Sun, 25 Dec 2016 06:11:07 +0000
Message-ID: <21403.patch.a8952b1ae4c2@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/a8952b1ae4c282808925bb6054c991edf38186d0
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This implements the deterministically generated UUIDs to be used while
mounting file systems, but only if there is no label set already. So the
user still has a way to set labels (which are also applied by nixpart)
and use them accordingly, even though the UUIDs should be more
distincive.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 27 ++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 39464dc20017..d9854b0e1529 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -272,16 +272,23 @@ in
         '';
       };
 
-      # If a fileSystems submodule references "btrfs." via the storage option,
-      # set the default value for fsType to "btrfs".
-      config = lib.mkIf (isBtrfs config.storage) {
-        fsType = lib.mkDefault "btrfs";
-      };
+      config = lib.mkMerge [
+        # If a fileSystems submodule references "btrfs." via the storage option,
+        # set the default value for fsType to "btrfs".
+        (lib.mkIf (isBtrfs config.storage) {
+          fsType = lib.mkDefault "btrfs";
+        })
+        # If no label is set, reference the device via the generated UUID in
+        # genericOptions.uuid.
+        (lib.mkIf (config.storage != null && config.label == null) {
+          device = "/dev/disk/by-uuid/${config.storage.config.uuid}";
+        })
+      ];
     }));
   };
 
   options.swapDevices = mkOption {
-    type = types.listOf (types.submodule {
+    type = types.listOf (types.submodule ({ config, options, ... }: {
       options.storage = storageLib.mkDeviceSpecOption {
         validDeviceTypes = containerTypes;
         typeContainer = types.nullOr;
@@ -293,7 +300,13 @@ in
           this swap device.
         '';
       };
-    });
+
+      # If no label is set, reference the device via the generated UUID in
+      # genericOptions.uuid.
+      config = lib.mkIf (config.storage != null && !options.label.isDefined) {
+        device = "/dev/disk/by-uuid/${config.storage.config.uuid}";
+      };
+    }));
   };
 
   config = {
