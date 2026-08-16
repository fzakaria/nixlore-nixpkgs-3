From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] lib.options: extract optionToDocItem and foldOptionSet
Date: Sun, 16 Aug 2026 16:10:55 +0000
Message-ID: <553364.patch.d17105381864@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/d171053818641bfe5e788ccf5022acf299b1e854
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 166 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 112 insertions(+), 54 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..871f923c8045 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -6,7 +6,6 @@
 let
   inherit (lib)
     all
-    collect
     concatLists
     concatMap
     concatMapStringsSep
@@ -24,11 +23,11 @@ let
     length
     mapAttrs
     optional
-    optionals
     take
     ;
   inherit (lib.attrsets)
     attrByPath
+    attrValues
     catAttrs
     optionalAttrs
     showAttrPath
@@ -564,66 +563,125 @@ rec {
   */
   getFiles = catAttrs "file";
 
+  /**
+    Check whether an option has an explicit or implicit default value.
+    Accounts for `defaultText`, explicit `default`, and type `emptyValue`
+    (excluding submodules which may fail without user definitions).
+  */
+  hasOptionDefault =
+    opt:
+    opt ? defaultText
+    || opt ? default
+    || ((opt.type or { }).emptyValue or { }) ? value && (opt.type or { }).getSubModules or null == null;
+
+  /**
+    Transform a raw module option set into a base documentation attribute set.
+
+    # Inputs
+
+    `opt`
+
+    : An evaluated module option attribute set (e.g. from `evalModules`).
+
+    # Type
+
+    ```
+    optionToDocItem :: Option -> AttrSet
+    ```
+  */
+  optionToDocItem =
+    opt:
+    let
+      name = showOption opt.loc;
+      visible = opt.visible or true;
+    in
+    {
+      description = opt.description or null;
+      declarations = filter (x: x != unknownModule) opt.declarations;
+      internal = opt.internal or false;
+      visible = if isBool visible then visible else visible == "shallow";
+      readOnly = opt.readOnly or false;
+      type = opt.type.description or "unspecified";
+    }
+    // optionalAttrs (opt ? example) {
+      example = builtins.addErrorContext "while evaluating the example of option `${name}`" (
+        renderOptionValue opt.example
+      );
+    }
+    // optionalAttrs (hasOptionDefault opt) {
+      default =
+        builtins.addErrorContext
+          "while evaluating the ${
+            if opt ? defaultText then "defaultText" else "default value"
+          } of option `${name}`"
+          (renderOptionValue (opt.defaultText or opt.default or opt.type.emptyValue.value));
+    }
+    // optionalAttrs (opt ? relatedPackages && opt.relatedPackages != null) {
+      inherit (opt) relatedPackages;
+    };
+
+  /**
+    Generic traversal algebra over a module option attribute set hierarchy.
+
+    # Inputs
+
+    `handlers`
+
+    : An attribute set containing optional callback handlers (`onOption`, `onAttrSet`, `empty`).
+
+    # Type
+
+    ```
+    foldOptionSet :: AttrSet -> (OptionSet | Option) -> Any
+    ```
+  */
+  foldOptionSet =
+    {
+      onOption ?
+        doc: subDocs: opt:
+        empty,
+      onAttrSet ? recurse: set: empty,
+      empty ? { },
+      ...
+    }:
+    let
+      recurse =
+        tree:
+        if isOption tree then
+          let
+            v = tree.visible or true;
+            subVisible = if isBool v then v else v == "transparent";
+            ss = tree.type.getSubOptions tree.loc;
+            subDocs = if subVisible && ss != { } then recurse ss else empty;
+          in
+          onOption (optionToDocItem tree) subDocs tree
+        else
+          onAttrSet recurse tree;
+    in
+    recurse;
+
   # Generate documentation template from the list of option declaration like
   # the set generated with filterOptionSets.
   optionAttrSetToDocList = optionAttrSetToDocList' [ ];
 
   optionAttrSetToDocList' =
     _: options:
-    concatMap (
-      opt:
-      let
-        name = showOption opt.loc;
-        visible = opt.visible or true;
-        docOption = {
-          loc = opt.loc;
-          inherit name;
-          description = opt.description or null;
-          declarations = filter (x: x != unknownModule) opt.declarations;
-          internal = opt.internal or false;
-          visible = if isBool visible then visible else visible == "shallow";
-          readOnly = opt.readOnly or false;
-          type = opt.type.description or "unspecified";
-        }
-        // optionalAttrs (opt ? example) {
-          example = builtins.addErrorContext "while evaluating the example of option `${name}`" (
-            renderOptionValue opt.example
-          );
-        }
-        //
-          optionalAttrs
-            (
-              opt ? defaultText
-              || opt ? default
-              # Render emptyValue-based defaults, but only for types without
-              # submodules (e.g. types.submodule). Submodules may evaluate to
-              # error without user defs, and their sub-options are documented
-              # individually, so best to skip those here.
-              || ((opt.type or { }).emptyValue or { }) ? value && (opt.type or { }).getSubModules or null == null
-            )
+    foldOptionSet {
+      onOption =
+        doc: subDocs: opt:
+        [
+          (
             {
-              default =
-                builtins.addErrorContext
-                  "while evaluating the ${
-                    if opt ? defaultText then "defaultText" else "default value"
-                  } of option `${name}`"
-                  (renderOptionValue (opt.defaultText or opt.default or opt.type.emptyValue.value));
+              inherit (opt) loc;
+              name = showOption opt.loc;
             }
-        // optionalAttrs (opt ? relatedPackages && opt.relatedPackages != null) {
-          inherit (opt) relatedPackages;
-        };
-
-        subOptions =
-          let
-            ss = opt.type.getSubOptions opt.loc;
-          in
-          if ss != { } then optionAttrSetToDocList' opt.loc ss else [ ];
-        subOptionsVisible = if isBool visible then visible else visible == "transparent";
-      in
-      # To find infinite recursion in NixOS option docs:
-      # builtins.trace opt.loc
-      [ docOption ] ++ optionals subOptionsVisible subOptions
-    ) (collect isOption options);
+            // doc
+          )
+        ]
+        ++ subDocs;
+      onAttrSet = recurse: set: concatMap recurse (attrValues set);
+      empty = [ ];
+    } options;
 
   /**
     This function recursively removes all derivation attributes from
