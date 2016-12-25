From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/88] nixos/storage: Gracefully handle storage.btrfs
Date: Sun, 25 Dec 2016 06:10:40 +0000
Message-ID: <21403.patch.6217686df59b@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/6217686df59b93868776dac35ee8560ae9864406
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an exception to the container types (isContainer in
deviceTypes) in that we *only* allow fsType to be "btrfs" for btrfs
subvolumes.

If this is set to something else than "btrfs", throw an assertion error
printing the conflicting options.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index 19a07a9a7ffd..4a8039285512 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -297,6 +297,9 @@ let
     };
   };
 
+  # Return true if an option is referencing a btrfs storage specification.
+  isBtrfs = storage: lib.isString storage && lib.hasPrefix "btrfs." storage;
+
 in
 
 {
@@ -315,17 +318,23 @@ in
   }) deviceTypes;
 
   options.fileSystems = mkOption {
-    type = types.loaOf (types.submodule {
+    type = types.loaOf (types.submodule ({ config, ... }: {
       options.storage = mkOption {
         default = null;
         example = "partition.root";
-        type = types.nullOr (deviceSpecType containerTypes);
+        type = types.nullOr (deviceSpecType (containerTypes ++ [ "btrfs" ]));
         description = ''
           Storage device from <option>storage.*</option> to use for
           this file system.
         '';
       };
-    });
+
+      # If a fileSystems submodule references "btrfs." via the storage option,
+      # set the default value for fsType to "btrfs".
+      config = lib.mkIf (isBtrfs config.storage) {
+        fsType = lib.mkDefault "btrfs";
+      };
+    }));
   };
 
   options.swapDevices = mkOption {
@@ -341,4 +350,13 @@ in
       };
     });
   };
+
+  # Make sure that whenever a fsType is set to something different than "btrfs"
+  # while using a "btrfs" device spec type we throw an assertion error.
+  config.assertions = lib.mapAttrsToList (fs: cfg: {
+    assertion = if isBtrfs cfg.storage then cfg.fsType == "btrfs" else true;
+    message = "The option `fileSystems.${fs}.fsType' is `${cfg.fsType}' but"
+            + " \"btrfs\" is expected because `fileSystems.${fs}.storage'"
+            + " is set to `${cfg.storage}'.";
+  }) config.fileSystems;
 }
