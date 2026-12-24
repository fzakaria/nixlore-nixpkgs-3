From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.modules, lib.options, lib.types: eliminate O(n^2) option and type merges
Date: Thu, 24 Dec 2026 11:51:58 +0000
Message-ID: <606875.patch.bfa9e2590f3c@nixpkgs.nixlore.dev>
In-Reply-To: <606875@nixpkgs.nixlore.dev>
References: <606875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606875/commits/bfa9e2590f3ceef0475f9182edd3d3089670a772
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224115158.mrh5jEeFjcXtn3BxzOC2rNy5f04oNJ36YnLuAbcoCsU@z>

Assisted-by: Antigravity (Gemini)
---
 lib/modules.nix | 46 ++++++++++++++++++++++++++++++++++------------
 lib/options.nix |  4 ++--
 lib/types.nix   | 40 ++++++++++++++++++++++------------------
 3 files changed, 58 insertions(+), 32 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 61c70b391604..db240e9dc83b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1542,11 +1542,19 @@ let
     cfg:
     if cfg ? _type then
       if cfg._type == "if" then
-        pushDownContent (_: mkIf cfg.condition) cfg.content
+        pushDownContent (_: content: {
+          _type = "if";
+          inherit (cfg) condition;
+          inherit content;
+        }) cfg.content
       else if cfg._type == "merge" then
         concatMap pushDownProperties cfg.contents
       else if cfg._type == "override" then
-        pushDownContent (_: mkOverride cfg.priority) cfg.content
+        pushDownContent (_: content: {
+          _type = "override";
+          inherit (cfg) priority;
+          inherit content;
+        }) cfg.content
       # FIXME: handle mkOrder?
       else
         [ cfg ]
@@ -2157,16 +2165,30 @@ let
     from: to: mergeFn:
     { config, options, ... }:
     {
-      options = foldl' recursiveUpdate { } (
-        map (
-          path:
-          setAttrByPath path (mkOption {
-            visible = false;
-            # To use the value in mergeFn without triggering errors
-            default = "_mkMergedOptionModule";
-          })
-        ) from
-      );
+      options =
+        let
+          mergeOpts =
+            sets:
+            if length sets == 1 then
+              head sets
+            else if (head sets) ? _type then
+              last sets
+            else
+              zipAttrsWith (_: mergeOpts) sets;
+        in
+        if from == [ ] then
+          { }
+        else
+          mergeOpts (
+            map (
+              path:
+              setAttrByPath path (mkOption {
+                visible = false;
+                # To use the value in mergeFn without triggering errors
+                default = "_mkMergedOptionModule";
+              })
+            ) from
+          );
 
       config = {
         warnings = filter (x: x != "") (
diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..27d1967e3d90 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -432,9 +432,9 @@ rec {
     else if all isList list then
       concatLists list
     else if all isAttrs list then
-      foldl' lib.mergeAttrs { } list
+      if length list < 128 then foldl' lib.mergeAttrs { } list else lib.mergeAttrsList list
     else if all isBool list then
-      foldl' lib."or" false list
+      builtins.any (x: x) list
     else if all isString list then
       lib.concatStrings list
     else if all isInt list && all (x: x == head list) list then
diff --git a/lib/types.nix b/lib/types.nix
index 7bc536e52af7..a0f3e0e76289 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -8,6 +8,7 @@
 let
   inherit (lib)
     all
+    any
     elem
     flip
     hasContext
@@ -45,6 +46,7 @@ let
     filterAttrs
     hasAttr
     mapAttrs
+    mergeAttrsList
     optionalAttrs
     zipAttrsWith
     ;
@@ -552,12 +554,9 @@ rec {
     check = isBool;
     merge =
       loc: defs:
-      foldl' (
-        result: def:
-        # Under the assumption that .check always runs before merge, we can assume that all defs.*.value
-        # have been forced, and therefore we assume we don't introduce order-dependent strictness here
-        result || def.value
-      ) false defs;
+      # Under the assumption that .check always runs before merge, we can assume that all defs.*.value
+      # have been forced, and therefore we assume we don't introduce order-dependent strictness here
+      any (def: def.value) defs;
   };
 
   /**
@@ -851,7 +850,12 @@ rec {
     check = isAttrs;
     merge =
       loc: defs:
-      if length defs == 1 then (head defs).value else foldl' (res: def: res // def.value) { } defs;
+      if length defs == 1 then
+        (head defs).value
+      else if length defs < 128 then
+        foldl' (res: def: res // def.value) { } defs
+      else
+        mergeAttrsList (getValues defs);
     emptyValue = {
       value = { };
     };
@@ -1239,17 +1243,17 @@ rec {
             allItems = concatMap defToItems defs;
 
             # Per key, find the highest override priority (lowest number)
-            winningOverridePrio = foldl' (
-              acc: item:
-              let
-                prev = acc.${item.key} or defaultOverridePriority;
-              in
-              if item.overridePrio < prev then
-                acc // { ${item.key} = item.overridePrio; }
-              else
-                # minimize `//` operations
-                acc
-            ) { } allItems;
+            winningOverridePrio =
+              mapAttrs
+                (
+                  _: group:
+                  foldl' (a: b: if b.overridePrio < a then b.overridePrio else a) defaultOverridePriority group
+                )
+                (
+                  builtins.groupBy (item: item.key) (
+                    filter (item: item.overridePrio < defaultOverridePriority) allItems
+                  )
+                );
 
             # Keep only items at the winning override priority for their key
             items = sort (a: b: a.prio < b.prio) (
