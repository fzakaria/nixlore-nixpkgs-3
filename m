From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 74/88] nixos/storage: Make devspec an attrset internally
Date: Sun, 25 Dec 2016 06:11:05 +0000
Message-ID: <21403.patch.8e861d2eeb99@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/8e861d2eeb99d86096efa6b0e482e69d6e4dfb6a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far we passed the device specification as-is to nixpart, but from
within the module system it's quite tricky to validate or look up such a
string, because we need to parse it every time we need to do a look up
an a configuration value in "storage.*".

Now a device specification is an attribute set consisting of a `name'
and a `type' attribute. We also have a new applyTypeContainer attribute
we need to pass to mkDeviceSpecOption so that we can properly convert
things such as "listOf devspecType" into a list of valid internal
representations of device specifications.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix |  7 +++++++
 nixos/modules/tasks/storage/lib.nix     | 26 ++++++++++++++++++++-----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 6c971bc35995..39464dc20017 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -75,6 +75,7 @@ let
   orderableOptions = deviceSpec: {
     options.before = storageLib.mkDeviceSpecOption {
       typeContainer = types.listOf;
+      applyTypeContainer = map;
       validDeviceTypes = [ deviceSpec.name ];
       default = [];
       description = ''
@@ -85,6 +86,7 @@ let
 
     options.after = storageLib.mkDeviceSpecOption {
       typeContainer = types.listOf;
+      applyTypeContainer = map;
       validDeviceTypes = [ deviceSpec.name ];
       default = [];
       description = ''
@@ -114,6 +116,7 @@ let
 
     devices = storageLib.mkDeviceSpecOption {
       typeContainer = types.listOf;
+      applyTypeContainer = map;
       validDeviceTypes = containerTypes;
       description = ''
         List of devices that will be part of this array.
@@ -124,6 +127,7 @@ let
   volgroupOptions.options = {
     devices = storageLib.mkDeviceSpecOption {
       typeContainer = types.listOf;
+      applyTypeContainer = map;
       validDeviceTypes = containerTypes;
       description = ''
         List of devices that will be part of this volume group.
@@ -143,6 +147,7 @@ let
   btrfsOptions.options = {
     devices = storageLib.mkDeviceSpecOption {
       typeContainer = types.listOf;
+      applyTypeContainer = map;
       validDeviceTypes = containerTypes;
       description = ''
         List of devices that will be part of this BTRFS volume.
@@ -258,6 +263,7 @@ in
       options.storage = storageLib.mkDeviceSpecOption {
         validDeviceTypes = containerTypes ++ [ "btrfs" ];
         typeContainer = types.nullOr;
+        applyTypeContainer = fun: val: if val == null then null else fun val;
         default = null;
         example = "partition.root";
         description = ''
@@ -279,6 +285,7 @@ in
       options.storage = storageLib.mkDeviceSpecOption {
         validDeviceTypes = containerTypes;
         typeContainer = types.nullOr;
+        applyTypeContainer = fun: val: if val == null then null else fun val;
         default = null;
         example = "partition.swap";
         description = ''
diff --git a/nixos/modules/tasks/storage/lib.nix b/nixos/modules/tasks/storage/lib.nix
index 9d8d1f521aa3..e3c3f4a6a35b 100644
--- a/nixos/modules/tasks/storage/lib.nix
+++ b/nixos/modules/tasks/storage/lib.nix
@@ -83,6 +83,17 @@ let
     strAssertions = lib.concatStringsSep "\n" (assertions);
   in if assertions == [] then true else builtins.trace strAssertions false;
 
+  /* Decode a device specification string like "partition.foo" into an attribute
+   * set consisting of the attributes `type' ("partition" here) and `name'
+   * ("foo" here).
+   */
+  decodeSpec = spec: let
+    typeAndName = builtins.match "([a-z]+)\\.([a-zA-Z0-9_-]+)" spec;
+  in if typeAndName == null then null else {
+    type = lib.head typeAndName;
+    name = lib.last typeAndName;
+  };
+
   /* Validate the device specification and return true if it's valid or false if
    * it's not.
    *
@@ -99,14 +110,13 @@ let
     invalidNameMsg =
       "Device `${type}.${name}' does not exist in `config.storage.*'.";
     syntaxError = builtins.trace syntaxErrorMsg false;
-    typeAndName = builtins.match "([a-z]+)\\.([a-zA-Z0-9_-]+)" spec;
-    type = lib.head typeAndName;
-    name = lib.last typeAndName;
+    decoded = decodeSpec spec;
+    inherit (decoded) type name;
     assertName = if (cfg.${type} or {}) ? ${name} then true
                  else builtins.trace invalidNameMsg false;
     assertType = if lib.elem type validTypes then assertName
                  else builtins.trace invalidTypeMsg false;
-  in if typeAndName == null then syntaxError else assertType;
+  in if decoded == null then syntaxError else assertType;
 
   deviceSpecType = validTypes: lib.mkOptionType {
     name = "deviceSpec";
@@ -127,13 +137,19 @@ in {
       # wrap the deviceSpecType in any other container type in lib.types.
       typeContainer = attrs.typeContainer or lib.id;
     in typeContainer (deviceSpecType validDeviceTypes);
+    # `applyTypeContainer' is a function that's used to unpack the individual
+    # deviceSpecType from the typeContainer. So for example if typeContainer is
+    # `listOf', the applyTypeContainer function is "map".
+    apply = (attrs.applyTypeContainer or lib.id) decodeSpec;
     description = attrs.description + ''
       The device specification has to be in the form
       <literal>&lt;type&gt;.&lt;name&gt;</literal> where <literal>type</literal>
       is ${oneOf (attrs.validDeviceTypes or [])} and <literal>name</literal> is
       the name in <option>storage.sometype.name</option>.
     '';
-  } // removeAttrs attrs [ "validDeviceTypes" "typeContainer" "description" ]);
+  } // removeAttrs attrs [
+    "validDeviceTypes" "typeContainer" "applyTypeContainer" "description"
+  ]);
 
   types = {
     size = lib.mkOptionType {
