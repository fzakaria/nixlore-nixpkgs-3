From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] lib.options: replace loose infix type matching in optionToDoc
Date: Sun, 16 Aug 2026 16:11:04 +0000
Message-ID: <553364.patch.51245475ba9a@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/51245475ba9a84188d086f5b3d192124b907deed
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 54 ++++++++++++++++++++++++++++++----------------
 lib/tests/misc.nix | 12 ++++++++++-
 2 files changed, 47 insertions(+), 19 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index bd60e35b1cc4..f99c6bc4a3fc 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -40,7 +40,6 @@ let
     concatMapStrings
     concatStringsSep
     escapeURL
-    hasInfix
     hasPrefix
     isStringLike
     replaceStrings
@@ -761,8 +760,40 @@ rec {
           defs = foldl' (acc: r: acc // r.defs) { } results;
         };
 
+        isAttrsOf =
+          n:
+          elem n [
+            "attrsof"
+            "lazyattrsof"
+          ];
+
         base =
-          if hasInfix "int" name then
+          if
+            elem name [
+              "str"
+              "nonemptystr"
+              "singlelinestr"
+              "separatedstring"
+              "lines"
+              "path"
+              "package"
+            ]
+            || hasPrefix "strmatching " name
+            || hasPrefix "passwdentry " name
+          then
+            mkLeaf {
+              type = "string";
+            }
+          else if
+            elem name [
+              "int"
+              "intbetween"
+              "unsignedint"
+              "positiveint"
+            ]
+            || hasPrefix "unsignedint" name
+            || hasPrefix "signedint" name
+          then
             mkLeaf {
               type = "integer";
             }
@@ -770,21 +801,10 @@ rec {
             mkLeaf {
               type = "boolean";
             }
-          else if hasInfix "float" name || hasInfix "number" name then
+          else if name == "float" || hasPrefix "number" name then
             mkLeaf {
               type = "number";
             }
-          else if
-            hasInfix "str" name
-            || elem name [
-              "lines"
-              "path"
-              "package"
-            ]
-          then
-            mkLeaf {
-              type = "string";
-            }
           else if name == "enum" then
             let
               vals = type.functor.payload.values or [ ];
@@ -842,7 +862,7 @@ rec {
                 items = elemRes.schema;
               };
             }
-          else if hasInfix "attrsof" name then
+          else if isAttrsOf name then
             elemRes
             // {
               schema = {
@@ -883,9 +903,7 @@ rec {
                 else
                   rawFf;
               ffElemType =
-                if
-                  ffType != null && hasInfix "attrsof" (toLower (ffType.name or "")) && ffType.nestedTypes ? elemType
-                then
+                if ffType != null && isAttrsOf (toLower (ffType.name or "")) && ffType.nestedTypes ? elemType then
                   ffType.nestedTypes.elemType
                 else
                   null;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 8c72e559c481..1ff6b092c0aa 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3633,6 +3633,12 @@ runTests {
           options.emptySub = lib.mkOption {
             type = lib.types.submodule { };
           };
+          options.regexStr = lib.mkOption {
+            type = lib.types.strMatching ".*(int|float|number|bool|attrsOf).*";
+          };
+          options.passwdPath = lib.mkOption {
+            type = lib.types.passwdEntry lib.types.path;
+          };
         };
         options = (evalModules { modules = [ module ]; }).options;
         optionDoc = optionToDoc options;
@@ -3690,6 +3696,8 @@ runTests {
         freeformNullOrType = optionDoc.properties.freeformNullOrSub.additionalProperties.type;
         emptySubType = optionDoc.properties.emptySub.type;
         emptySubAdditionalProps = optionDoc.properties.emptySub.additionalProperties;
+        regexStrType = optionDoc.properties.regexStr.type;
+        passwdPathType = optionDoc.properties.passwdPath.type;
 
         # Parity check: verify foldOptionSet preserves optionAttrSetToDocList traversal
         docListCount = length docList;
@@ -3740,8 +3748,10 @@ runTests {
       freeformNullOrType = "integer";
       emptySubType = "object";
       emptySubAdditionalProps = false;
+      regexStrType = "string";
+      passwdPathType = "string";
 
-      docListCount = 36;
+      docListCount = 38;
     };
   };
 
