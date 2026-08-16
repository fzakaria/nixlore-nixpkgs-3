From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] lib.options: emit implicit emptyValue defaults in optionToDoc
Date: Sun, 16 Aug 2026 16:11:05 +0000
Message-ID: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/b220ba6abc34426cb2515844adeedea6e0e8e0b7
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 18 ++++++++++++------
 lib/tests/misc.nix | 24 ++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index f99c6bc4a3fc..c43c3152afa0 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -574,16 +574,16 @@ rec {
   */
   getFiles = catAttrs "file";
 
+  hasEmptyValueDefault =
+    opt:
+    ((opt.type or { }).emptyValue or { }) ? value && (opt.type or { }).getSubModules or null == null;
+
   /**
     Check whether an option has an explicit or implicit default value.
     Accounts for `defaultText`, explicit `default`, and type `emptyValue`
     (excluding submodules which may fail without user definitions).
   */
-  hasOptionDefault =
-    opt:
-    opt ? defaultText
-    || opt ? default
-    || ((opt.type or { }).emptyValue or { }) ? value && (opt.type or { }).getSubModules or null == null;
+  hasOptionDefault = opt: opt ? defaultText || opt ? default || hasEmptyValueDefault opt;
 
   /**
     Transform a raw module option set into a base documentation attribute set.
@@ -1057,10 +1057,16 @@ rec {
           doc: subDocs: opt:
           let
             tRes = typeToSchema' [ ] opt.type subDocs;
+            hasJsonDefault =
+              if opt ? default then
+                isJsonValue opt.default
+              else
+                !(opt ? defaultText) && hasEmptyValueDefault opt && isJsonValue opt.type.emptyValue.value;
+            jsonDefault = if opt ? default then opt.default else opt.type.emptyValue.value;
             schema =
               removeAttrs doc (nonStandardKeys ++ optional (doc.description == null) "description")
               // tRes.schema
-              // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }
+              // optionalAttrs hasJsonDefault { default = jsonDefault; }
               // optionalAttrs (opt ? example && isJsonValue opt.example) { examples = [ opt.example ]; }
               // optionalAttrs (doc ? default) { ${ext "defaultText"} = doc.default; }
               // optionalAttrs (doc ? example) { ${ext "example"} = doc.example; }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1ff6b092c0aa..f4bc93f4499e 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4056,6 +4056,19 @@ runTests {
             emptyValueOpt = lib.mkOption {
               type = lib.types.listOf lib.types.str;
             };
+            nullOrOpt = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
+            };
+            customEmptyValueOpt = lib.mkOption {
+              type = lib.mkOptionType {
+                name = "customEmpty";
+                emptyValue.value = 2;
+              };
+            };
+            defaultTextOverridesEmpty = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
+              defaultText = lib.literalExpression "pkgs.foo";
+            };
           };
         };
         eval = lib.evalModules { modules = [ module ]; };
@@ -4065,14 +4078,25 @@ runTests {
       {
         inputRequired = inputDoc.required;
         outputRequired = outputDoc.required;
+        emptyValueDefault = inputDoc.properties.emptyValueOpt.default;
+        nullOrDefault = inputDoc.properties.nullOrOpt.default;
+        customEmptyDefault = inputDoc.properties.customEmptyValueOpt.default;
+        defaultTextHasNoDefault = !(inputDoc.properties.defaultTextOverridesEmpty ? default);
       };
     expected = {
       inputRequired = [ "noDefault" ];
       outputRequired = [
+        "customEmptyValueOpt"
+        "defaultTextOverridesEmpty"
         "emptyValueOpt"
         "hasDefault"
         "noDefault"
+        "nullOrOpt"
       ];
+      emptyValueDefault = [ ];
+      nullOrDefault = null;
+      customEmptyDefault = 2;
+      defaultTextHasNoDefault = true;
     };
   };
 
