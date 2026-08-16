From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib.options: key $defs entries as <hash8>-<desc> in optionToDoc
Date: Sun, 16 Aug 2026 16:11:02 +0000
Message-ID: <553364.patch.f31d27db37a8@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/f31d27db37a8727d81a309b2963b5c0e5bbc9876
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 55 ++++++++++++++++++++++++++++++++++------------
 lib/tests/misc.nix | 39 ++++++++++++++++++++++++++++----
 2 files changed, 76 insertions(+), 18 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index bfb5e1ee6d5c..5b691e9bcba0 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -45,12 +45,14 @@ let
     hasPrefix
     isStringLike
     replaceStrings
+    substring
     toLower
     ;
   inherit (lib.types)
     mkOptionType
     ;
   inherit (lib.lists)
+    findFirstIndex
     last
     remove
     toList
@@ -87,6 +89,15 @@ let
 
   escapeJsonPointer = s: escapeURL (replaceStrings [ "~" "/" ] [ "~0" "~1" ] s);
 
+  rewriteRefs =
+    old: new: v:
+    if isAttrs v then
+      mapAttrs (k: x: if k == "$ref" && x == old then new else rewriteRefs old new x) v
+    else if isList v then
+      map (rewriteRefs old new) v
+    else
+      v;
+
   primitiveTypes = {
     str = "string";
     nonemptystr = "string";
@@ -135,11 +146,16 @@ let
           name = toLower (type.name or "");
           desc = type.description or (type.name or "");
           nested = type.nestedTypes or { };
+          seenIdx = findFirstIndex (t: t == type) null seen;
+          selfRef = "__ref__:${toString (length seen)}";
         in
-        if desc != "" && elem type seen then
-          (mkRef desc)
-          // {
-            referenced = [ desc ];
+        if desc != "" && seenIdx != null then
+          let
+            ref = "__ref__:${toString seenIdx}";
+          in
+          {
+            schema."$ref" = ref;
+            referenced = [ ref ];
             defs = { };
           }
         else
@@ -266,13 +282,23 @@ let
               else
                 subRes;
           in
-          if desc != "" && elem desc base.referenced then
-            (mkRef desc)
-            // {
-              referenced = remove desc base.referenced;
-              defs = base.defs // {
-                ${desc} = base.schema;
-              };
+          if desc != "" && elem selfRef base.referenced then
+            let
+              hash = substring 0 8 (
+                builtins.hashString "sha256" (builtins.toJSON (rewriteRefs selfRef "$self" base.schema))
+              );
+              key = "${hash}-${desc}";
+              ref = (mkRef key).schema."$ref";
+            in
+            {
+              schema."$ref" = ref;
+              referenced = remove selfRef base.referenced;
+              defs = rewriteRefs selfRef ref (
+                base.defs
+                // {
+                  ${key} = base.schema;
+                }
+              );
             }
           else
             base;
@@ -925,9 +951,10 @@ rec {
     `SHOULD`/`RECOMMENDED`). Non-JSON values, `literalExpression`, and `literalMD` remain
     in `x-defaultText`/`x-example`.
 
-    Recursive types are placed in `$defs` keyed by `type.description` so shared types like
-    `lib.types.json` share one entry; distinct recursive types with the same description
-    can collide.
+    Recursive types are placed in `$defs` as `<hash8>-<description>` (matching the
+    `/nix/store/` naming convention) using an 8-character SHA-256 prefix of the schema
+    shape with self-references replaced by a placeholder, so shared types like
+    `lib.types.json` deduplicate while distinct same-description types do not collide.
 
     Non-JSON Nix types (`lines`, `path`, `package`) map to `string` as a best-effort
     fallback (`functionTo` is left unconstrained `{}`).
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 700c1bd7f949..a3578d379f55 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3868,28 +3868,59 @@ runTests {
             };
           in
           self;
+        nodeList =
+          let
+            self = lib.mkOptionType {
+              name = "nodeList";
+              description = "node";
+              check = _: true;
+              nestedTypes.elemType = lib.types.listOf self;
+            };
+          in
+          self;
+        nodeAttrs =
+          let
+            self = lib.mkOptionType {
+              name = "nodeAttrs";
+              description = "node";
+              check = _: true;
+              nestedTypes.elemType = lib.types.attrsOf self;
+            };
+          in
+          self;
         doc =
           optionToDoc
             (evalModules {
               modules = [
                 {
                   options.json = lib.mkOption { type = lib.types.json; };
+                  options.jsonList = lib.mkOption { type = lib.types.listOf lib.types.json; };
                   options.slash = lib.mkOption { type = slashTree; };
+                  options.sameDesc = lib.mkOption { type = lib.types.either nodeList nodeAttrs; };
                 }
               ];
             }).options;
       in
       {
         jsonRef = doc.properties.json."$ref";
+        jsonListRef = doc.properties.jsonList.items."$ref";
         slashRef = doc.properties.slash."$ref";
+        sameDescRefs = map (s: s."$ref") doc.properties.sameDesc.anyOf;
         defsKeys = builtins.attrNames doc."$defs";
       };
     expected = {
-      jsonRef = "#/$defs/JSON%20value";
-      slashRef = "#/$defs/tree~1node";
+      jsonRef = "#/$defs/54b7944f-JSON%20value";
+      jsonListRef = "#/$defs/54b7944f-JSON%20value";
+      slashRef = "#/$defs/6d1e4f74-tree~1node";
+      sameDescRefs = [
+        "#/$defs/6d1e4f74-node"
+        "#/$defs/b5cf1aac-node"
+      ];
       defsKeys = [
-        "JSON value"
-        "tree/node"
+        "54b7944f-JSON value"
+        "6d1e4f74-node"
+        "6d1e4f74-tree/node"
+        "b5cf1aac-node"
       ];
     };
   };
