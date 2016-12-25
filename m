From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/88] storage: Move types and sizeUnits into new lib.nix
Date: Sun, 25 Dec 2016 06:10:45 +0000
Message-ID: <21403.patch.cf912a178a94@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/cf912a178a948955927d8304c25d3e2654e3a632
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should leave the default.nix with only option declarations and
without our custom types. The move of sizeUnits to lib.nix is currently
a bit of a workaround, but we're going to untangle that later.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage/default.nix | 141 +++---------------------
 nixos/modules/tasks/storage/lib.nix     | 129 ++++++++++++++++++++++
 2 files changed, 143 insertions(+), 127 deletions(-)
 create mode 100644 nixos/modules/tasks/storage/lib.nix

diff --git a/nixos/modules/tasks/storage/default.nix b/nixos/modules/tasks/storage/default.nix
index 4a8039285512..10b7d94a6457 100644
--- a/nixos/modules/tasks/storage/default.nix
+++ b/nixos/modules/tasks/storage/default.nix
@@ -2,122 +2,7 @@
 
 let
   inherit (lib) mkOption types;
-
-  sizeUnits = {
-    b = "byte";
-    kib = "kibibyte (1024 bytes)";
-    mib = "mebibyte (1024 kibibytes)";
-    gib = "gibibyte (1024 mebibytes)";
-    tib = "tebibyte (1024 gibibytes)";
-    pib = "pebibyte (1024 tebibytes)";
-    eib = "exbibyte (1024 pebibytes)";
-    zib = "zebibyte (1024 exbibytes)";
-    yib = "yobibyte (1024 zebibytes)";
-    kb = "kilobyte (1000 bytes)";
-    mb = "megabyte (1000 kilobytes)";
-    gb = "gigabyte (1000 megabytes)";
-    tb = "terabyte (1000 gigabytes)";
-    pb = "petabyte (1000 terabytes)";
-    eb = "exabyte (1000 petabytes)";
-    zb = "zettabyte (1000 exabytes)";
-    yb = "yottabyte (1000 zettabytes)";
-  };
-
-  /* Return a string enumerating the list of `valids' in a way to be more
-   * friendly to human readers.
-   *
-   * For example if the list is [ "a" "b" "c" ] the result is:
-   *
-   *   "one of `a', `b' or `c'"
-   *
-   * If `valids' contains only two elements, like [ "a" "b" ] the result is:
-   *
-   *   "either `a' or `b'"
-   *
-   * If `valids' is a singleton list, like [ "lonely" ] the result is:
-   *
-   *   "`lonely'"
-   *
-   * Note that it is expected that `valids' is non-empty and no extra
-   * checking is done to show a reasonable error message if that's the
-   * case.
-   */
-  oneOf = valids: let
-    inherit (lib) head init last;
-    quote = name: "`${name}'";
-    len = builtins.length valids;
-    two = "either ${quote (head valids)} or ${quote (last valids)}";
-    multi = "one of " + lib.concatMapStringsSep ", " quote (init valids)
-          + " or ${quote (last valids)}";
-  in if len > 2 then multi else if len == 2 then two else quote (head valids);
-
-  /* Make sure that the size units defined in a size type are correct.
-   *
-   * We can have simple `{ kb = 123; }' size units but also multiple size units,
-   * like this:
-   *
-   *   { b = 100; kb = 200; mib = 300; yib = 400; }
-   *
-   * This function returns true or false depending on whether the unit size type
-   * is correct or not. If it's incorrect, builtins.trace is used to print a
-   * more helpful error message than the generic one we get from the NixOS
-   * module system.
-   */
-  assertUnits = attrs: let
-    quoteUnit = unit: "`${unit}'";
-    unitList = lib.attrNames sizeUnits;
-    validStr = lib.concatMapStringsSep ", " quoteUnit (lib.init unitList)
-             + " or ${quoteUnit (lib.last unitList)}";
-    errSize = unit: "Size for ${quoteUnit unit} has to be an integer.";
-    errUnit = unit: "Unit ${quoteUnit unit} is not valid, "
-                  + "it has to be one of ${validStr}.";
-    errEmpty = "Size units attribute set cannot be empty.";
-    assertSize = unit: size: lib.optional (!lib.isInt size) (errSize unit);
-    assertUnit = unit: size: if sizeUnits ? ${unit} then assertSize unit size
-                             else lib.singleton (errUnit unit);
-    assertions = if attrs == {} then lib.singleton errEmpty
-                 else lib.flatten (lib.mapAttrsToList assertUnit attrs);
-    strAssertions = lib.concatStringsSep "\n" (assertions);
-  in if assertions == [] then true else builtins.trace strAssertions false;
-
-  sizeType = lib.mkOptionType {
-    name = "size";
-    description = "\"fill\", integer in bytes or attrset of unit -> size";
-    check = s: s == "fill" || lib.isInt s || (lib.isAttrs s && assertUnits s);
-    merge = lib.mergeEqualOption;
-  };
-
-  /* Validate the device specification and return true if it's valid or false if
-   * it's not.
-   *
-   * As with assertUnits, builtins.trace is used to print an additional error
-   * message.
-   */
-  assertSpec = validTypes: spec: let
-    syntaxErrorMsg =
-      "Device specification \"${spec}\" needs to be in the form " +
-      "`<type>.<name>', where `name' may only contain letters (lower and " +
-      "upper case), numbers, underscores (_) and dashes (-)";
-    invalidTypeMsg =
-      "Device type `${type}' is invalid and needs to be ${oneOf validTypes}.";
-    invalidNameMsg =
-      "Device `${type}.${name}' does not exist in `config.storage.*'.";
-    syntaxError = builtins.trace syntaxErrorMsg false;
-    typeAndName = builtins.match "([a-z]+)\\.([a-zA-Z0-9_-]+)" spec;
-    type = lib.head typeAndName;
-    name = lib.last typeAndName;
-    assertName = if (config.storage.${type} or {}) ? ${name} then true
-                 else builtins.trace invalidNameMsg false;
-    assertType = if lib.elem type validTypes then assertName
-                 else builtins.trace invalidTypeMsg false;
-  in if typeAndName == null then syntaxError else assertType;
-
-  deviceSpecType = validTypes: lib.mkOptionType {
-    name = "deviceSpec";
-    description = "device specification of <type>.<name>";
-    check = spec: lib.isString spec && assertSpec validTypes spec;
-    merge = lib.mergeEqualOption;
-  };
+  storageLib = import ./lib.nix { inherit lib; cfg = config.storage; };
 
   containerTypes = let
     filterFun = lib.const (attrs: attrs.isContainer or false);
@@ -125,7 +10,7 @@ let
 
   resizableOptions = deviceSpec: {
     options.size = mkOption {
-      type = sizeType;
+      type = storageLib.types.size;
       example = { gib = 1; mb = 234; };
       apply = s: if lib.isInt s then { b = s; } else s;
       description = ''
@@ -141,7 +26,7 @@ let
             <term><option>${size}</option></term>
             <listitem><para>${desc}</para></listitem>
           </varlistentry>
-          '') sizeUnits)}
+          '') storageLib.sizeUnits)}
         </variablelist>
       '';
     };
@@ -149,7 +34,7 @@ let
 
   orderableOptions = deviceSpec: {
     options.before = mkOption {
-      type = types.listOf (deviceSpecType [ deviceSpec.name ]);
+      type = types.listOf (storageLib.types.deviceSpec [ deviceSpec.name ]);
       default = [];
       description = ''
         List of ${deviceSpec.description}s that will be created after this
@@ -158,7 +43,7 @@ let
     };
 
     options.after = mkOption {
-      type = types.listOf (deviceSpecType [ deviceSpec.name ]);
+      type = types.listOf (storageLib.types.deviceSpec [ deviceSpec.name ]);
       default = [];
       description = ''
         List of ${deviceSpec.description}s that will be created prior to this
@@ -169,7 +54,7 @@ let
 
   partitionOptions.options = {
     targetDevice = mkOption {
-      type = deviceSpecType containerTypes;
+      type = storageLib.types.deviceSpec containerTypes;
       description = ''
         The target device of this partition.
       '';
@@ -186,7 +71,7 @@ let
     };
 
     devices = mkOption {
-      type = types.listOf (deviceSpecType containerTypes);
+      type = types.listOf (storageLib.types.deviceSpec containerTypes);
       description = ''
         List of devices that will be part of this array.
       '';
@@ -195,7 +80,7 @@ let
 
   volgroupOptions.options = {
     devices = mkOption {
-      type = types.listOf (deviceSpecType containerTypes);
+      type = types.listOf (storageLib.types.deviceSpec containerTypes);
       description = ''
         List of devices that will be part of this volume group.
       '';
@@ -204,7 +89,7 @@ let
 
   logvolOptions.options = {
     group = mkOption {
-      type = deviceSpecType [ "volgroup" ];
+      type = storageLib.types.deviceSpec [ "volgroup" ];
       description = ''
         The volume group this volume should be part of.
       '';
@@ -213,7 +98,7 @@ let
 
   btrfsOptions.options = {
     devices = mkOption {
-      type = types.listOf (deviceSpecType containerTypes);
+      type = types.listOf (storageLib.types.deviceSpec containerTypes);
       description = ''
         List of devices that will be part of this BTRFS volume.
       '';
@@ -322,7 +207,9 @@ in
       options.storage = mkOption {
         default = null;
         example = "partition.root";
-        type = types.nullOr (deviceSpecType (containerTypes ++ [ "btrfs" ]));
+        type = types.nullOr (storageLib.types.deviceSpec (containerTypes ++ [
+          "btrfs"
+        ]));
         description = ''
           Storage device from <option>storage.*</option> to use for
           this file system.
@@ -342,7 +229,7 @@ in
       options.storage = mkOption {
         default = null;
         example = "partition.swap";
-        type = types.nullOr (deviceSpecType containerTypes);
+        type = types.nullOr (storageLib.types.deviceSpec containerTypes);
         description = ''
           Storage device from <option>storage.*</option> to use for
           this swap device.
diff --git a/nixos/modules/tasks/storage/lib.nix b/nixos/modules/tasks/storage/lib.nix
new file mode 100644
index 000000000000..8a6dd30ad384
--- /dev/null
+++ b/nixos/modules/tasks/storage/lib.nix
@@ -0,0 +1,129 @@
+{ lib ? import ../../../../lib
+# This is the value of config.storage and it's needed to look up valid device
+# specifications.
+, cfg ? {}
+}:
+
+let
+  # A map of valid size units (attribute name) to their descriptions.
+  sizeUnits = {
+    b = "byte";
+    kib = "kibibyte (1024 bytes)";
+    mib = "mebibyte (1024 kibibytes)";
+    gib = "gibibyte (1024 mebibytes)";
+    tib = "tebibyte (1024 gibibytes)";
+    pib = "pebibyte (1024 tebibytes)";
+    eib = "exbibyte (1024 pebibytes)";
+    zib = "zebibyte (1024 exbibytes)";
+    yib = "yobibyte (1024 zebibytes)";
+    kb = "kilobyte (1000 bytes)";
+    mb = "megabyte (1000 kilobytes)";
+    gb = "gigabyte (1000 megabytes)";
+    tb = "terabyte (1000 gigabytes)";
+    pb = "petabyte (1000 terabytes)";
+    eb = "exabyte (1000 petabytes)";
+    zb = "zettabyte (1000 exabytes)";
+    yb = "yottabyte (1000 zettabytes)";
+  };
+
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
+  assertUnits = attrs: let
+    quoteUnit = unit: "`${unit}'";
+    unitList = lib.attrNames sizeUnits;
+    validStr = lib.concatMapStringsSep ", " quoteUnit (lib.init unitList)
+             + " or ${quoteUnit (lib.last unitList)}";
+    errSize = unit: "Size for ${quoteUnit unit} has to be an integer.";
+    errUnit = unit: "Unit ${quoteUnit unit} is not valid, "
+                  + "it has to be one of ${validStr}.";
+    errEmpty = "Size units attribute set cannot be empty.";
+    assertSize = unit: size: lib.optional (!lib.isInt size) (errSize unit);
+    assertUnit = unit: size: if sizeUnits ? ${unit} then assertSize unit size
+                             else lib.singleton (errUnit unit);
+    assertions = if attrs == {} then lib.singleton errEmpty
+                 else lib.flatten (lib.mapAttrsToList assertUnit attrs);
+    strAssertions = lib.concatStringsSep "\n" (assertions);
+  in if assertions == [] then true else builtins.trace strAssertions false;
+
+  /* Validate the device specification and return true if it's valid or false if
+   * it's not.
+   *
+   * As with assertUnits, builtins.trace is used to print an additional error
+   * message.
+   */
+  assertSpec = validTypes: spec: let
+    syntaxErrorMsg =
+      "Device specification \"${spec}\" needs to be in the form " +
+      "`<type>.<name>', where `name' may only contain letters (lower and " +
+      "upper case), numbers, underscores (_) and dashes (-)";
+    invalidTypeMsg =
+      "Device type `${type}' is invalid and needs to be ${oneOf validTypes}.";
+    invalidNameMsg =
+      "Device `${type}.${name}' does not exist in `config.storage.*'.";
+    syntaxError = builtins.trace syntaxErrorMsg false;
+    typeAndName = builtins.match "([a-z]+)\\.([a-zA-Z0-9_-]+)" spec;
+    type = lib.head typeAndName;
+    name = lib.last typeAndName;
+    assertName = if (cfg.${type} or {}) ? ${name} then true
+                 else builtins.trace invalidNameMsg false;
+    assertType = if lib.elem type validTypes then assertName
+                 else builtins.trace invalidTypeMsg false;
+  in if typeAndName == null then syntaxError else assertType;
+
+in {
+  inherit sizeUnits;
+
+  types = {
+    size = lib.mkOptionType {
+      name = "size";
+      description = "\"fill\", integer in bytes or attrset of unit -> size";
+      check = s: s == "fill" || lib.isInt s || (lib.isAttrs s && assertUnits s);
+      merge = lib.mergeEqualOption;
+    };
+
+    deviceSpec = validTypes: lib.mkOptionType {
+      name = "deviceSpec";
+      description = "device specification of <type>.<name>";
+      check = spec: lib.isString spec && assertSpec validTypes spec;
+      merge = lib.mergeEqualOption;
+    };
+  };
+}
