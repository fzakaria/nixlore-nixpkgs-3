From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/88] nixos/storage: Switch to a new mkDeviceSpecOption
Date: Sun, 25 Dec 2016 06:11:04 +0000
Message-ID: <21403.patch.17d464b9f77f@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/17d464b9f77f90ce319efc5b91a96489e15ae7ff
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having just a single type for a device specification doesn't work out
well if we want to have an apply function, which we do want, because it
makes more sense if we want to resolve such a device specification
without using builtins.match all over the place.

It also improves a lot in readability of the option descriptions,
because every such option now has not only a description of what a
device specification is but also lists the valid types for the device
specification.

This has another advantage that instead for something like the
following:

Type: list of device specification of <type>.<name>s

The type description is now just:

Type: list of device specifications

We're also heading for more consistency, speaking about "device
specification" or shortly "devspec". Say if we have something like
"storage.foo.bar", "foo.bar" is the "device specification" and "foo" is
the "device specification type" and "bar" is the "device specification
name".

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 45 ++++++++++++++-----------
 nixos/modules/tasks/storage/lib.nix     | 31 +++++++++++++----
 2 files changed, 49 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 910945cc3f5b..6c971bc35995 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -73,8 +73,9 @@ let
   };
 
   orderableOptions = deviceSpec: {
-    options.before = mkOption {
-      type = types.listOf (storageLib.types.deviceSpec [ deviceSpec.name ]);
+    options.before = storageLib.mkDeviceSpecOption {
+      typeContainer = types.listOf;
+      validDeviceTypes = [ deviceSpec.name ];
       default = [];
       description = ''
         List of ${deviceSpec.description}s that will be created after this
@@ -82,8 +83,9 @@ let
       '';
     };
 
-    options.after = mkOption {
-      type = types.listOf (storageLib.types.deviceSpec [ deviceSpec.name ]);
+    options.after = storageLib.mkDeviceSpecOption {
+      typeContainer = types.listOf;
+      validDeviceTypes = [ deviceSpec.name ];
       default = [];
       description = ''
         List of ${deviceSpec.description}s that will be created prior to this
@@ -93,8 +95,8 @@ let
   };
 
   partitionOptions.options = {
-    targetDevice = mkOption {
-      type = storageLib.types.deviceSpec containerTypes;
+    targetDevice = storageLib.mkDeviceSpecOption {
+      validDeviceTypes = containerTypes;
       description = ''
         The target device of this partition.
       '';
@@ -110,8 +112,9 @@ let
       '';
     };
 
-    devices = mkOption {
-      type = types.listOf (storageLib.types.deviceSpec containerTypes);
+    devices = storageLib.mkDeviceSpecOption {
+      typeContainer = types.listOf;
+      validDeviceTypes = containerTypes;
       description = ''
         List of devices that will be part of this array.
       '';
@@ -119,8 +122,9 @@ let
   };
 
   volgroupOptions.options = {
-    devices = mkOption {
-      type = types.listOf (storageLib.types.deviceSpec containerTypes);
+    devices = storageLib.mkDeviceSpecOption {
+      typeContainer = types.listOf;
+      validDeviceTypes = containerTypes;
       description = ''
         List of devices that will be part of this volume group.
       '';
@@ -128,8 +132,8 @@ let
   };
 
   logvolOptions.options = {
-    group = mkOption {
-      type = storageLib.types.deviceSpec [ "volgroup" ];
+    group = storageLib.mkDeviceSpecOption {
+      validDeviceTypes = [ "volgroup" ];
       description = ''
         The volume group this volume should be part of.
       '';
@@ -137,8 +141,9 @@ let
   };
 
   btrfsOptions.options = {
-    devices = mkOption {
-      type = types.listOf (storageLib.types.deviceSpec containerTypes);
+    devices = storageLib.mkDeviceSpecOption {
+      typeContainer = types.listOf;
+      validDeviceTypes = containerTypes;
       description = ''
         List of devices that will be part of this BTRFS volume.
       '';
@@ -250,12 +255,11 @@ in
 
   options.fileSystems = mkOption {
     type = types.loaOf (types.submodule ({ config, ... }: {
-      options.storage = mkOption {
+      options.storage = storageLib.mkDeviceSpecOption {
+        validDeviceTypes = containerTypes ++ [ "btrfs" ];
+        typeContainer = types.nullOr;
         default = null;
         example = "partition.root";
-        type = types.nullOr (storageLib.types.deviceSpec (containerTypes ++ [
-          "btrfs"
-        ]));
         description = ''
           Storage device from <option>storage.*</option> to use for
           this file system.
@@ -272,10 +276,11 @@ in
 
   options.swapDevices = mkOption {
     type = types.listOf (types.submodule {
-      options.storage = mkOption {
+      options.storage = storageLib.mkDeviceSpecOption {
+        validDeviceTypes = containerTypes;
+        typeContainer = types.nullOr;
         default = null;
         example = "partition.swap";
-        type = types.nullOr (storageLib.types.deviceSpec containerTypes);
         description = ''
           Storage device from <option>storage.*</option> to use for
           this swap device.
diff --git a/nixos/modules/tasks/storage/lib.nix b/nixos/modules/tasks/storage/lib.nix
index 8a6dd30ad384..9d8d1f521aa3 100644
--- a/nixos/modules/tasks/storage/lib.nix
+++ b/nixos/modules/tasks/storage/lib.nix
@@ -108,9 +108,33 @@ let
                  else builtins.trace invalidTypeMsg false;
   in if typeAndName == null then syntaxError else assertType;
 
+  deviceSpecType = validTypes: lib.mkOptionType {
+    name = "deviceSpec";
+    description = "device specification";
+    check = spec: lib.isString spec && assertSpec validTypes spec;
+    merge = lib.mergeEqualOption;
+  };
+
 in {
   inherit sizeUnits;
 
+  mkDeviceSpecOption = attrs: lib.mkOption ({
+    type = let
+      # This is a list of valid device types in a device specification, such as
+      # "partition", "disk" and so on.
+      validDeviceTypes = attrs.validDeviceTypes or [];
+      # The outer type wrapping the internal deviceSpecType, so it's possible to
+      # wrap the deviceSpecType in any other container type in lib.types.
+      typeContainer = attrs.typeContainer or lib.id;
+    in typeContainer (deviceSpecType validDeviceTypes);
+    description = attrs.description + ''
+      The device specification has to be in the form
+      <literal>&lt;type&gt;.&lt;name&gt;</literal> where <literal>type</literal>
+      is ${oneOf (attrs.validDeviceTypes or [])} and <literal>name</literal> is
+      the name in <option>storage.sometype.name</option>.
+    '';
+  } // removeAttrs attrs [ "validDeviceTypes" "typeContainer" "description" ]);
+
   types = {
     size = lib.mkOptionType {
       name = "size";
@@ -118,12 +142,5 @@ in {
       check = s: s == "fill" || lib.isInt s || (lib.isAttrs s && assertUnits s);
       merge = lib.mergeEqualOption;
     };
-
-    deviceSpec = validTypes: lib.mkOptionType {
-      name = "deviceSpec";
-      description = "device specification of <type>.<name>";
-      check = spec: lib.isString spec && assertSpec validTypes spec;
-      merge = lib.mergeEqualOption;
-    };
   };
 }
