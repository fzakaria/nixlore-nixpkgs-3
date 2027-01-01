From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: expose `bounds` on numeric types
Date: Fri, 01 Jan 2027 14:32:48 +0000
Message-ID: <610169.patch.2acd5abfcce0@nixpkgs.nixlore.dev>
In-Reply-To: <610169@nixpkgs.nixlore.dev>
References: <610169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610169/commits/2acd5abfcce053d80796db7ef38dc3c6e2ff63d5
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101143248.5Yo_EoIuTTMAc99Vdx07QROA0s0QNM_tw-wGw4ajZMs@z>

The range of types such as `port` and `ints.between` is only in the
`check` function and in the description text. Tools that read types,
for example to make a JSON Schema, cannot get the limits from these.

Add a `bounds` attribute to the types in `ints` and `numbers` that have
a range. `min` and `max` are inclusive, `exclusiveMin` is exclusive.
Type checks and type merges do not change.

Assisted-by: Claude:claude-opus-5-6
---
 lib/tests/misc.nix | 64 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/types.nix      | 44 +++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..54ff2281b9f5 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4729,6 +4729,70 @@ runTests {
       expected = derivation;
     };
 
+  testTypeBoundsInts = {
+    expr = mapAttrs (_: type: type.bounds) {
+      inherit (types) port;
+      inherit (types.ints)
+        positive
+        s8
+        u8
+        unsigned
+        ;
+      between = types.ints.between (-21) 43;
+    };
+    expected = {
+      between = {
+        min = -21;
+        max = 43;
+      };
+      port = {
+        min = 0;
+        max = 65535;
+      };
+      positive.min = 1;
+      s8 = {
+        min = -128;
+        max = 127;
+      };
+      u8 = {
+        min = 0;
+        max = 255;
+      };
+      unsigned.min = 0;
+    };
+  };
+  testTypeBoundsNumbers = {
+    expr = mapAttrs (_: type: type.bounds) {
+      inherit (types.numbers) nonnegative positive;
+      between = types.numbers.between 0 1.5;
+    };
+    expected = {
+      between = {
+        min = 0;
+        max = 1.5;
+      };
+      nonnegative.min = 0;
+      positive.exclusiveMin = 0;
+    };
+  };
+  # A type made with `addCheck` only accepts a subset, so the bounds stay correct.
+  testTypeBoundsAddCheck = {
+    expr = (types.addCheck types.port (x: x != 22)).bounds;
+    expected = {
+      min = 0;
+      max = 65535;
+    };
+  };
+  # Merged declarations do not keep the range check, so they must not have bounds.
+  testTypeBoundsMerged = {
+    expr = (types.mergeTypes types.port types.port) ? bounds;
+    expected = false;
+  };
+  testTypeBoundsUnbounded = {
+    expr = types.int ? bounds || types.number ? bounds;
+    expected = false;
+  };
+
   testTypeDescriptionInt = {
     expr = (with types; int).description;
     expected = "signed integer";
diff --git a/lib/types.nix b/lib/types.nix
index f70b39dbfcaf..47ffa503c23d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -610,6 +610,22 @@ rec {
     `types.ints.positive`
 
     :   A positive integer (that is > 0).
+
+    Each of these types has a `bounds` attribute, for use by tools that need the range of a type.
+    It contains the inclusive limits `min` and `max`.
+    A limit that does not apply is absent.
+
+    :::{.example}
+    # `bounds` of integer types usage example
+
+    ```nix
+    types.port.bounds
+    => { max = 65535; min = 0; }
+    types.ints.positive.bounds
+    => { min = 1; }
+    ```
+
+    :::
   */
   ints =
     let
@@ -621,6 +637,10 @@ rec {
         // {
           name = "intBetween";
           description = "integer between ${betweenDesc lowest highest}";
+          bounds = {
+            min = lowest;
+            max = highest;
+          };
         };
       ign =
         lowest: highest: name: docStart:
@@ -645,11 +665,13 @@ rec {
         name = "unsignedInt";
         description = "unsigned integer, meaning >=0";
         descriptionClass = "nonRestrictiveClause";
+        bounds.min = 0;
       };
       positive = addCheck lib.types.int (x: x > 0) // {
         name = "positiveInt";
         description = "positive integer, meaning >0";
         descriptionClass = "nonRestrictiveClause";
+        bounds.min = 1;
       };
       u8 = unsign 8 256;
       u16 = unsign 16 65536;
@@ -704,6 +726,22 @@ rec {
     `types.numbers.positive`
 
     :   A positive integer or floating point number (that is > 0).
+
+    Each of these types has a `bounds` attribute, for use by tools that need the range of a type.
+    It contains the inclusive limits `min` and `max`, or the exclusive limit `exclusiveMin`.
+    A limit that does not apply is absent.
+
+    :::{.example}
+    # `bounds` of number types usage example
+
+    ```nix
+    (types.numbers.between 0 1.5).bounds
+    => { max = 1.5; min = 0; }
+    types.numbers.positive.bounds
+    => { exclusiveMin = 0; }
+    ```
+
+    :::
   */
   numbers =
     let
@@ -718,17 +756,23 @@ rec {
         // {
           name = "numberBetween";
           description = "integer or floating point number between ${betweenDesc lowest highest}";
+          bounds = {
+            min = lowest;
+            max = highest;
+          };
         };
 
       nonnegative = addCheck number (x: x >= 0) // {
         name = "numberNonnegative";
         description = "nonnegative integer or floating point number, meaning >=0";
         descriptionClass = "nonRestrictiveClause";
+        bounds.min = 0;
       };
       positive = addCheck number (x: x > 0) // {
         name = "numberPositive";
         description = "positive integer or floating point number, meaning >0";
         descriptionClass = "nonRestrictiveClause";
+        bounds.exclusiveMin = 0;
       };
     };
 
