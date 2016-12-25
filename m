From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/88] nixos/storage: Validate device specification names
Date: Sun, 25 Dec 2016 06:10:39 +0000
Message-ID: <21403.patch.0fdc325fe6aa@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/0fdc325fe6aa4393a701011fe3cb58249313dcab
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever a device specification is cross-referenced we need to check
whether a definition for the exists. So for example if we have:

storage.mdraid.raid.devices = [ "partition.raid1" "partition.raid2" ];

We need to make sure here that storage.partition.raid1 and
storage.partition.raid2 are actually defined.

Of course we could check this within nixpart as well, but we want to
avoid such errors at run time.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index 7190dbb15621..19a07a9a7ffd 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ config, lib, ... }:
 
 let
   inherit (lib) mkOption types;
@@ -91,7 +91,7 @@ let
    * it's not.
    *
    * As with assertUnits, builtins.trace is used to print an additional error
-   * message. TODO: Check device name!
+   * message.
    */
   assertSpec = validTypes: spec: let
     syntaxErrorMsg =
@@ -99,11 +99,16 @@ let
       "`<type>.<name>', where `name' may only contain letters (lower and " +
       "upper case), numbers, underscores (_) and dashes (-)";
     invalidTypeMsg =
-      "Device type `${lib.head typeAndName}' is invalid and needs to be " +
-      "${oneOf validTypes}.";
+      "Device type `${type}' is invalid and needs to be ${oneOf validTypes}.";
+    invalidNameMsg =
+      "Device `${type}.${name}' does not exist in `config.storage.*'.";
     syntaxError = builtins.trace syntaxErrorMsg false;
     typeAndName = builtins.match "([a-z]+)\\.([a-zA-Z0-9_-]+)" spec;
-    assertType = if lib.elem (lib.head typeAndName) validTypes then true
+    type = lib.head typeAndName;
+    name = lib.last typeAndName;
+    assertName = if (config.storage.${type} or {}) ? ${name} then true
+                 else builtins.trace invalidNameMsg false;
+    assertType = if lib.elem type validTypes then assertName
                  else builtins.trace invalidTypeMsg false;
   in if typeAndName == null then syntaxError else assertType;
 
@@ -314,7 +319,7 @@ in
       options.storage = mkOption {
         default = null;
         example = "partition.root";
-        type = types.nullOr types.str;
+        type = types.nullOr (deviceSpecType containerTypes);
         description = ''
           Storage device from <option>storage.*</option> to use for
           this file system.
@@ -328,7 +333,7 @@ in
       options.storage = mkOption {
         default = null;
         example = "partition.swap";
-        type = types.nullOr types.str;
+        type = types.nullOr (deviceSpecType containerTypes);
         description = ''
           Storage device from <option>storage.*</option> to use for
           this swap device.
