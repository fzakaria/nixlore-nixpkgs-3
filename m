From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/88] nixos/storage: Flesh out checking of device specs
Date: Sun, 25 Dec 2016 06:10:36 +0000
Message-ID: <21403.patch.25fd47c1672e@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/25fd47c1672e33e94a260ccb9ebae96e5884d751
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every device specification is in the form "<type>.<name>" and so far the
type for referencing a specific device has been a plain types.str.

Now we're not only checking whether the device specification is a string
but also whether its syntax is correct and the type actually exists and
is valid for a particular option.

We now have a deviceTypes attribute set which is our main definition for
all available device specifications and it also categorizes them with
attributes like "resizable" or "orderable" which add the corresponding
options to the option set of the device specification submodule.

What's still missing are assertions on whether the actual name
references a device which actually has been defined.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 209 +++++++++++++++++++++-----------
 1 file changed, 140 insertions(+), 69 deletions(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index c822c59a445e..ae389e3b5c71 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -23,6 +23,46 @@ let
     yb = "yottabyte";
   };
 
+  /* Return a string enumerating the list of `valids' in a way to be more
+   * friendly to human readers.
+   *
+   * For example if the list is [ "a" "b" "c" ] the result is:
+   *
+   *   "one of `a', `b' or `c'"
+   *
+   * If `valids' contains only two elements, like [ "a" "b" ] the result is:
+   *
+   *   "either `a' or `b'"
+   *
+   * If `valids' is a singleton list, like [ "lonely" ] the result is:
+   *
+   *   "`lonely'"
+   *
+   * Note that it is expected that `valids' is non-empty and no extra
+   * checking is done to show a reasonable error message if that's the
+   * case.
+   */
+  oneOf = valids: let
+    inherit (lib) head init last;
+    quote = name: "`${name}'";
+    len = builtins.length valids;
+    two = "either ${quote (head valids)} or ${quote (last valids)}";
+    multi = "one of " + lib.concatMapStringsSep ", " quote (init valids)
+          + " or ${quote (last valids)}";
+  in if len > 2 then multi else if len == 2 then two else quote (head valids);
+
+  /* Make sure that the size units defined in a size type are correct.
+   *
+   * We can have simple `{ kb = 123; }' size units but also multiple size units,
+   * like this:
+   *
+   *   { b = 100; kb = 200; mib = 300; yib = 400; }
+   *
+   * This function returns true or false depending on whether the unit size type
+   * is correct or not. If it's incorrect, builtins.trace is used to print a
+   * more helpful error message than the generic one we get from the NixOS
+   * module system.
+   */
   assertUnits = attrs: let
     quoteUnit = unit: "`${unit}'";
     unitList = lib.attrNames sizeUnits;
@@ -47,18 +87,47 @@ let
     merge = lib.mergeEqualOption;
   };
 
-  deviceType = types.str;
-  volgroupType = types.str;
+  /* Validate the device specification and return true if it's valid or false if
+   * it's not.
+   *
+   * As with assertUnits, builtins.trace is used to print an additional error
+   * message. TODO: Check device name!
+   */
+  assertSpec = validTypes: spec: let
+    syntaxErrorMsg =
+      "Device specification \"${spec}\" needs to be in the form " +
+      "`<type>.<name>', where `name' may only contain letters (lower and " +
+      "upper case), numbers, underscores (_) and dashes (-)";
+    invalidTypeMsg =
+      "Device type `${lib.head typeAndName}' is invalid and needs to be " +
+      "${oneOf validTypes}.";
+    syntaxError = builtins.trace syntaxErrorMsg false;
+    typeAndName = builtins.match "([a-z]+)\\.([a-zA-Z0-9_-]+)" spec;
+    assertType = if lib.elem (lib.head typeAndName) validTypes then true
+                 else builtins.trace invalidTypeMsg false;
+  in if typeAndName == null then syntaxError else assertType;
+
+  deviceSpecType = validTypes: lib.mkOptionType {
+    name = "deviceSpec";
+    description = "device specification of <type>.<name>";
+    check = spec: lib.isString spec && assertSpec validTypes spec;
+    merge = lib.mergeEqualOption;
+  };
+
+  containerTypes = let
+    filterFun = lib.const (attrs: attrs.isContainer or false);
+  in lib.attrNames (lib.filterAttrs filterFun deviceTypes);
 
-  commonOptions = {
-    size = mkOption {
+  resizableOptions = deviceSpec: {
+    options.size = mkOption {
       type = sizeType;
       example = { gib = 1; mb = 234; };
       apply = s: if lib.isInt s then { b = s; } else s;
       description = ''
-        Size of the partition either as an integer in bytes, an attribute set of
-        size units or the special string <literal>fill</iiteral> which uses the
-        remaining size of the target device.
+        Size of the ${deviceSpec.description} either as an integer in bytes, an
+        attribute set of size units or the special string
+        <literal>fill</literal> which uses the remaining size of the target
+        device.
 
         Allowed size units are:
         <variablelist>
@@ -71,36 +140,38 @@ let
         </variablelist>
       '';
     };
+  };
 
-    before = mkOption {
-      type = types.listOf deviceType;
+  orderableOptions = deviceSpec: {
+    options.before = mkOption {
+      type = types.listOf (deviceSpecType [ deviceSpec.name ]);
       default = [];
       description = ''
-        List of devices/partitions that will be created
-        after this partition.
+        List of ${deviceSpec.description}s that will be created after this
+        ${deviceSpec.description}.
       '';
     };
 
-    after = mkOption {
-      type = types.listOf deviceType;
+    options.after = mkOption {
+      type = types.listOf (deviceSpecType [ deviceSpec.name ]);
       default = [];
       description = ''
-        List of devices/partitions that will be created
-        prior to this partition.
+        List of ${deviceSpec.description}s that will be created prior to this
+        ${deviceSpec.description}.
       '';
     };
   };
 
-  partitionOptions.options = commonOptions // {
+  partitionOptions.options = {
     targetDevice = mkOption {
-      type = deviceType;
+      type = deviceSpecType containerTypes;
       description = ''
         The target device of this partition.
       '';
     };
   };
 
-  mdraidOptions.options = commonOptions // {
+  mdraidOptions.options = {
     level = mkOption {
       type = types.int;
       default = 1;
@@ -110,25 +181,25 @@ let
     };
 
     devices = mkOption {
-      type = types.listOf deviceType;
+      type = types.listOf (deviceSpecType containerTypes);
       description = ''
         List of devices that will be part of this array.
       '';
     };
   };
 
-  volgroupOptions.options = commonOptions // {
+  volgroupOptions.options = {
     devices = mkOption {
-      type = types.listOf deviceType;
+      type = types.listOf (deviceSpecType containerTypes);
       description = ''
         List of devices that will be part of this volume group.
       '';
     };
   };
 
-  logvolOptions.options = commonOptions // {
+  logvolOptions.options = {
     group = mkOption {
-      type = volgroupType;
+      type = deviceSpecType [ "volgroup" ];
       description = ''
         The volume group this volume should be part of.
       '';
@@ -137,7 +208,7 @@ let
 
   btrfsOptions.options = {
     devices = mkOption {
-      type = types.listOf deviceType;
+      type = types.listOf (deviceSpecType containerTypes);
       description = ''
         List of devices that will be part of this BTRFS volume.
       '';
@@ -185,56 +256,56 @@ let
     };
   };
 
-in
-
-{
-  options.storage = {
-    partition = mkOption {
-      type = types.attrsOf (types.submodule partitionOptions);
-      default = {};
-      description = ''
-        Storage configuration for a disk partition.
-      '';
+  deviceTypes = {
+    disk = {
+      description = "disk";
+      isContainer = true;
+      options = diskOptions;
     };
-
-    mdraid = mkOption {
-      type = types.attrsOf (types.submodule mdraidOptions);
-      default = {};
-      description = ''
-        Storage configuration for a RAID device.
-      '';
+    partition = {
+      description = "disk partition";
+      isContainer = true;
+      orderable = true;
+      resizable = true;
+      options = partitionOptions;
     };
-
-    volgroup = mkOption {
-      type = types.attrsOf (types.submodule volgroupOptions);
-      default = {};
-      description = ''
-        Storage configuration for a LVM volume group.
-      '';
+    mdraid = {
+      description = "MD RAID device";
+      isContainer = true;
+      orderable = true;
+      options = mdraidOptions;
     };
-
-    logvol = mkOption {
-      type = types.attrsOf (types.submodule logvolOptions);
-      default = {};
-      description = ''
-        Storage configuration for a LVM logical volume.
-      '';
+    volgroup = {
+      description = "LVM volume group";
+      options = volgroupOptions;
     };
-
-    btrfs = mkOption {
-      type = types.attrsOf (types.submodule btrfsOptions);
-      default = {};
-      description = ''
-        Storage configuration for a BTRFS volume.
-      '';
+    logvol = {
+      description = "LVM logical volume";
+      isContainer = true;
+      orderable = true;
+      resizable = true;
+      options = logvolOptions;
     };
-
-    disk = mkOption {
-      type = types.attrsOf (types.submodule diskOptions);
-      default = {};
-      description = ''
-        Storage configuration for a disk.
-      '';
+    btrfs = {
+      description = "BTRFS volume";
+      options = btrfsOptions;
     };
   };
+
+in
+
+{
+  options.storage = lib.mapAttrs (devType: attrs: mkOption {
+    type = let
+      deviceSpec = attrs // { name = devType; };
+      orderable = attrs.orderable or false;
+      resizable = attrs.resizable or false;
+    in types.attrsOf (types.submodule {
+      imports = lib.singleton attrs.options
+             ++ lib.optional orderable (orderableOptions deviceSpec)
+             ++ lib.optional resizable (resizableOptions deviceSpec);
+    });
+    default = {};
+    description = "Storage configuration for a ${attrs.description}.";
+  }) deviceTypes;
 }
