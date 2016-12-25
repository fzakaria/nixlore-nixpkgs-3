From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/88] nixos/storage: Refactor size/grow options
Date: Sun, 25 Dec 2016 06:10:27 +0000
Message-ID: <21403.patch.b73449b002dd@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/b73449b002dd45948a43a7dbe8a69fc2e0ac9f08
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grow option now is no longer necessary, because the same effect can
be achieved by setting size to "fill". This also means that setting the
size option is now mandatory, thus it doesn't have a default value.

Instead of allowing a string for specifying size units we now use
attribute sets to do so, for example:

storage.partition.foo.size.mb = 123;

This would result into the "foo" partition being created with a size of
123 MB.

Of course it's possible to specify several units, for example:

storage.partition.foo.size = { mb = 123; kb = 456; b = 789; };

Now the type checking is also improved, so it actually shows more
information about which value is incorrectly set and why.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/modules/tasks/storage.nix | 78 ++++++++++++++++++++++++++-------
 1 file changed, 62 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/tasks/storage.nix b/nixos/modules/tasks/storage.nix
index ddba145926af..1e4c0b46ada9 100644
--- a/nixos/modules/tasks/storage.nix
+++ b/nixos/modules/tasks/storage.nix
@@ -1,27 +1,73 @@
 { lib, ... }:
 
-with lib;
-
 let
-  sizeType = types.either types.int types.str;
+  inherit (lib) mkOption types;
+
+  sizeUnits = {
+    b = "byte";
+    kib = "kibibyte";
+    mib = "mebibyte";
+    gib = "gibibyte";
+    tib = "tebibyte";
+    pib = "pebibyte";
+    eib = "exbibyte";
+    zib = "zebibyte";
+    yib = "yobibyte";
+    kb = "kilobyte";
+    mb = "megabyte";
+    gb = "gigabyte";
+    tb = "terabyte";
+    pb = "petabyte";
+    eb = "exabyte";
+    zb = "zettabyte";
+    yb = "yottabyte";
+  };
+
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
+  sizeType = lib.mkOptionType {
+    name = "size";
+    description = "\"fill\", integer in megabytes or attrset of unit -> size";
+    check = s: s == "fill" || lib.isInt s || (lib.isAttrs s && assertUnits s);
+    merge = lib.mergeEqualOption;
+  };
+
   deviceType = types.str;
   volgroupType = types.str;
 
   commonOptions = {
-    grow = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Grow the partition to the remaining size of the target device.
-      '';
-    };
-
     size = mkOption {
-      type = types.nullOr sizeType;
-      default = null;
-      description = ''
-        Size of the partition either as an integer in megabytes or
-        as a string with a size multiplier suffix (M, G, T, ...).
+      type = sizeType;
+      example = { gib = 1; mb = 234; };
+      description = ''
+        Size of the partition either as an integer in megabytes, an attribute
+        set of size units or the special string <literal>fill</iiteral> which
+        uses the remaining size of the target device.
+
+        Allowed size units are:
+        <variablelist>
+          ${lib.concatStrings (lib.mapAttrsToList (size: desc: ''
+          <varlistentry>
+            <term><option>${size}</option></term>
+            <listitem><para>${desc}</para></listitem>
+          </varlistentry>
+          '') sizeUnits)}
+        </variablelist>
       '';
     };
 
