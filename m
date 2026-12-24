From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.modules, lib.options, lib.types: eliminate loop helper churn in hot paths
Date: Thu, 24 Dec 2026 11:51:59 +0000
Message-ID: <606875.patch.1ae5ca218720@nixpkgs.nixlore.dev>
In-Reply-To: <606875@nixpkgs.nixlore.dev>
References: <606875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606875/commits/1ae5ca2187201c30e803ba18af5898f35d4029e6
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                          | 18 +++++---
 lib/modules/generic/meta-maintainers.nix |  3 +-
 lib/options.nix                          | 56 +++++++++++++++---------
 lib/types.nix                            |  2 +-
 4 files changed, 49 insertions(+), 30 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index db240e9dc83b..b226ccf6f661 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -2191,17 +2191,21 @@ let
           );
 
       config = {
-        warnings = filter (x: x != "") (
-          map (
-            f:
+        warnings = concatMap (
+          f:
+          let
+            val = getAttrFromPath f config;
+          in
+          if val != "_mkMergedOptionModule" then
             let
-              val = getAttrFromPath f config;
               opt = getAttrFromPath f options;
             in
-            optionalString (val != "_mkMergedOptionModule")
+            [
               "The option `${showOption f}' defined in ${showFiles opt.files} has been changed to `${showOption to}' that has a different type. Please read `${showOption to}' documentation and update your configuration accordingly."
-          ) from
-        );
+            ]
+          else
+            [ ]
+        ) from;
       }
       // setAttrByPath to (
         mkMerge (
diff --git a/lib/modules/generic/meta-maintainers.nix b/lib/modules/generic/meta-maintainers.nix
index 4c8e0bf5fb5b..159f9b198e65 100644
--- a/lib/modules/generic/meta-maintainers.nix
+++ b/lib/modules/generic/meta-maintainers.nix
@@ -9,7 +9,8 @@ let
 
   # The resulting value of this type shows where all values were defined
   sourceList = types.listOf types.raw // {
-    merge = loc: defs: lib.listToAttrs (lib.map ({ file, value }: lib.nameValuePair file value) defs);
+    merge =
+      loc: defs: builtins.listToAttrs (builtins.map ({ file, value }: { name = file; inherit value; }) defs);
   };
 in
 {
diff --git a/lib/options.nix b/lib/options.nix
index 27d1967e3d90..835401909e84 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -585,22 +585,26 @@ rec {
           readOnly = opt.readOnly or false;
           type = opt.type.description or "unspecified";
         }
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
+        // (
+          if opt ? example then
+            {
+              example = builtins.addErrorContext "while evaluating the example of option `${name}`" (
+                renderOptionValue opt.example
+              );
+            }
+          else
+            { }
+        )
+        // (
+          if
+            opt ? defaultText
+            || opt ? default
+            # Render emptyValue-based defaults, but only for types without
+            # submodules (e.g. types.submodule). Submodules may evaluate to
+            # error without user defs, and their sub-options are documented
+            # individually, so best to skip those here.
+            || ((opt.type or { }).emptyValue or { }) ? value && (opt.type or { }).getSubModules or null == null
+          then
             {
               default =
                 builtins.addErrorContext
@@ -609,9 +613,17 @@ rec {
                   } of option `${name}`"
                   (renderOptionValue (opt.defaultText or opt.default or opt.type.emptyValue.value));
             }
-        // optionalAttrs (opt ? relatedPackages && opt.relatedPackages != null) {
-          inherit (opt) relatedPackages;
-        };
+          else
+            { }
+        )
+        // (
+          if opt ? relatedPackages && opt.relatedPackages != null then
+            {
+              inherit (opt) relatedPackages;
+            }
+          else
+            { }
+        );
 
         subOptions =
           let
@@ -622,7 +634,7 @@ rec {
       in
       # To find infinite recursion in NixOS option docs:
       # builtins.trace opt.loc
-      [ docOption ] ++ optionals subOptionsVisible subOptions
+      if subOptionsVisible then [ docOption ] ++ subOptions else [ docOption ]
     ) (collect isOption options);
 
   /**
@@ -849,7 +861,9 @@ rec {
         # Split it into its lines
         lines = filter (v: !isList v) (builtins.split "\n" prettyEval.value);
         # Only display the first 5 lines, and indent them for better visibility
-        value = concatStringsSep "\n    " (take 5 lines ++ optional (length lines > 5) "...");
+        value = concatStringsSep "\n    " (
+          if length lines > 5 then take 5 lines ++ [ "..." ] else take 5 lines
+        );
         result =
           # Don't print any value if evaluating the value strictly fails
           if !prettyEval.success then
diff --git a/lib/types.nix b/lib/types.nix
index a0f3e0e76289..42fa909d4514 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1682,7 +1682,7 @@ rec {
         in
         attrTag (
           mapAttrs (
-            tag: opt: opt // (optionalAttrs (tagsWithNewTypes ? ${tag}) { type = tagsWithNewTypes.${tag}; })
+            tag: opt: if tagsWithNewTypes ? ${tag} then opt // { type = tagsWithNewTypes.${tag}; } else opt
           ) tags
         );
       functor = defaultFunctor "attrTag" // {
