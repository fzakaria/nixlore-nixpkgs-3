From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/88] nixos/storage/disk: Allow only one match method
Date: Sun, 25 Dec 2016 06:10:55 +0000
Message-ID: <21403.patch.02765b407fee@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/02765b407fee962ef42accbeabfdfea3f563cf46
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having multiple matchers is a bit tricky if we don't know how they
should be combined. For example if we have a match on a label and a
device name and both produce valid matches, which one should we choose?

So let's restrict the use of device matchers to allow only one method
right now. If we later figure out a better way how to combine these
matchers, we can still lift this restriction easily.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 37 +++++++++++++++++++------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index c2443463c6cf..23076f646950 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -160,14 +160,35 @@ let
   # Return true if an option is referencing a btrfs storage specification.
   isBtrfs = storage: lib.isString storage && lib.hasPrefix "btrfs." storage;
 
-  # Make sure that whenever a fsType is set to something different than "btrfs"
-  # while using a "btrfs" device spec type we throw an assertion error.
-  assertions = lib.mapAttrsToList (fs: cfg: {
-    assertion = if isBtrfs cfg.storage then cfg.fsType == "btrfs" else true;
-    message = "The option `fileSystems.${fs}.fsType' is `${cfg.fsType}' but"
-            + " \"btrfs\" is expected because `fileSystems.${fs}.storage'"
-            + " is set to `${cfg.storage}'.";
-  }) config.fileSystems;
+  assertions = let
+    # Make sure that whenever a fsType is set to something different than
+    # "btrfs" while using a "btrfs" device spec type we throw an assertion
+    # error.
+    btrfsAssertions = lib.mapAttrsToList (fs: cfg: {
+      assertion = if isBtrfs cfg.storage then cfg.fsType == "btrfs" else true;
+      message = "The option `fileSystems.${fs}.fsType' is `${cfg.fsType}' but"
+              + " \"btrfs\" is expected because `fileSystems.${fs}.storage'"
+              + " is set to `${cfg.storage}'.";
+    }) config.fileSystems;
+
+    # Only allow one match method to be set for a disk and throw an assertion
+    # if either no match methods or too many (more than one) are defined.
+    matcherAssertions = lib.mapAttrsToList (disk: cfg: let
+      inherit (lib) attrNames filterAttrs;
+      isMatcher = name: name != "_module" && name != "allowIncomplete";
+      filterMatcher = name: val: isMatcher name && val != null;
+      defined = attrNames (filterAttrs filterMatcher cfg.match);
+      amount = lib.length defined;
+      optStr = "`storage.disk.${disk}'";
+      noneMsg = "No match methods have been defined for ${optStr}.";
+      manyMsg = "The disk ${optStr} has more than one match methods"
+              + " defined: ${lib.concatStringsSep ", " defined}";
+    in {
+      assertion = amount == 1;
+      message = if amount < 1 then noneMsg else manyMsg;
+    }) config.storage.disk;
+
+  in btrfsAssertions ++ matcherAssertions;
 
 in
 
