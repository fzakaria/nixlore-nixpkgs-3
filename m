From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/88] nixos/storage: Check assertions when building JSON
Date: Sun, 25 Dec 2016 06:10:51 +0000
Message-ID: <21403.patch.109f782cdf89@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/109f782cdf8929ab2209e0719320dd1745378b6a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want the evaluation to fail if one or more assertions arise in the
storage module. However, we don't want to raise unrelated assertions,
because these are clearly the job of system.build.toplevel and only are
relevant for a full system.

However, we still propagate the assertions down to config.assertions, so
that whenever a full system is built, the storage assertions get thrown
as well (if there are any).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 31 ++++++++++++++-----------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 304ecd45bd62..c2443463c6cf 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -160,6 +160,15 @@ let
   # Return true if an option is referencing a btrfs storage specification.
   isBtrfs = storage: lib.isString storage && lib.hasPrefix "btrfs." storage;
 
+  # Make sure that whenever a fsType is set to something different than "btrfs"
+  # while using a "btrfs" device spec type we throw an assertion error.
+  assertions = lib.mapAttrsToList (fs: cfg: {
+    assertion = if isBtrfs cfg.storage then cfg.fsType == "btrfs" else true;
+    message = "The option `fileSystems.${fs}.fsType' is `${cfg.fsType}' but"
+            + " \"btrfs\" is expected because `fileSystems.${fs}.storage'"
+            + " is set to `${cfg.storage}'.";
+  }) config.fileSystems;
+
 in
 
 {
@@ -214,18 +223,14 @@ in
     });
   };
 
-  # Make sure that whenever a fsType is set to something different than "btrfs"
-  # while using a "btrfs" device spec type we throw an assertion error.
-  config.assertions = lib.mapAttrsToList (fs: cfg: {
-    assertion = if isBtrfs cfg.storage then cfg.fsType == "btrfs" else true;
-    message = "The option `fileSystems.${fs}.fsType' is `${cfg.fsType}' but"
-            + " \"btrfs\" is expected because `fileSystems.${fs}.storage'"
-            + " is set to `${cfg.storage}'.";
-  }) config.fileSystems;
-
-  config.system.build.nixpart-spec = let
-    json = builtins.toJSON {
+  config = {
+    inherit assertions;
+    system.build.nixpart-spec = let
+      # Only check assertions for this module.
+      failed = map (x: x.message) (lib.filter (x: !x.assertion) assertions);
+      failedStr = lib.concatMapStringsSep "\n" (x: "- ${x}") failed;
+    in pkgs.writeText "nixpart.json" (if failed == [] then builtins.toJSON {
       inherit (config) fileSystems swapDevices storage;
-    };
-  in pkgs.writeText "nixpart.json" json;
+    } else throw "\nFailed assertions:\n${failedStr}");
+  };
 }
