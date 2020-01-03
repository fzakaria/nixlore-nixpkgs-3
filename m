From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Revert "lib/types: Add types.submoduleWith for more flexibility than types.submodule"
Date: Fri, 03 Jan 2020 13:44:49 +0000
Message-ID: <76881.patch.f52bf269767c@nixpkgs.nixlore.dev>
In-Reply-To: <76881@nixpkgs.nixlore.dev>
References: <76881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76881/commits/f52bf269767c847fc55a320c1620b525e2cdd8bf
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 5002e6afbc70c6bf80efa5f997707b877cb59cdd.

See https://github.com/NixOS/nixpkgs/pull/75031
---
 lib/types.nix | 62 +++++++++++++--------------------------------------
 1 file changed, 15 insertions(+), 47 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index de3c4f0d6030..5e9a28ac4f0a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -358,41 +358,25 @@ rec {
     };
 
     # A submodule (like typed attribute set). See NixOS manual.
-    submodule = modules: submoduleWith {
-      shorthandOnlyDefinesConfig = true;
-      modules = toList modules;
-    };
-
-    submoduleWith =
-      { modules
-      , specialArgs ? {}
-      , shorthandOnlyDefinesConfig ? false
-      }@attrs:
+    submodule = opts:
       let
+        opts' = toList opts;
         inherit (lib.modules) evalModules;
-
-        coerce = unify: value: if isFunction value
-          then setFunctionArgs (args: unify (value args)) (functionArgs value)
-          else unify (if shorthandOnlyDefinesConfig then { config = value; } else value);
-
-        allModules = defs: modules ++ imap1 (n: { value, file }:
-          # Annotate the value with the location of its definition for better error messages
-          coerce (lib.modules.unifyModuleSyntax file "${toString file}-${toString n}") value
-        ) defs;
-
       in
       mkOptionType rec {
         name = "submodule";
         check = x: isAttrs x || isFunction x;
         merge = loc: defs:
-          (evalModules {
-            modules = allModules defs;
-            inherit specialArgs;
+          let
+            coerce = def: if isFunction def then def else { config = def; };
+            modules = opts' ++ map (def: { _file = def.file; imports = [(coerce def.value)]; }) defs;
+          in (evalModules {
+            inherit modules;
             args.name = last loc;
             prefix = loc;
           }).config;
         getSubOptions = prefix: (evalModules
-          { inherit modules prefix specialArgs;
+          { modules = opts'; inherit prefix;
             # This is a work-around due to the fact that some sub-modules,
             # such as the one included in an attribute set, expects a "args"
             # attribute to be given to the sub-module. As the option
@@ -410,29 +394,13 @@ rec {
             # It shouldn't cause an issue since this is cosmetic for the manual.
             args.name = "‹name›";
           }).options;
-        getSubModules = modules;
-        substSubModules = m: submoduleWith (attrs // {
-          modules = m;
-        });
-        functor = defaultFunctor name // {
-          type = types.submoduleWith;
-          payload = {
-            modules = modules;
-            specialArgs = specialArgs;
-            shorthandOnlyDefinesConfig = shorthandOnlyDefinesConfig;
-          };
-          binOp = lhs: rhs: {
-            modules = lhs.modules ++ rhs.modules;
-            specialArgs =
-              let intersecting = builtins.intersectAttrs lhs.specialArgs rhs.specialArgs;
-              in if intersecting == {}
-              then lhs.specialArgs // rhs.specialArgs
-              else throw "A submoduleWith option is declared multiple times with the same specialArgs \"${toString (attrNames intersecting)}\"";
-            shorthandOnlyDefinesConfig =
-              if lhs.shorthandOnlyDefinesConfig == rhs.shorthandOnlyDefinesConfig
-              then lhs.shorthandOnlyDefinesConfig
-              else throw "A submoduleWith option is declared multiple times with conflicting shorthandOnlyDefinesConfig values";
-          };
+        getSubModules = opts';
+        substSubModules = m: submodule m;
+        functor = (defaultFunctor name) // {
+          # Merging of submodules is done as part of mergeOptionDecls, as we have to annotate
+          # each submodule with its location.
+          payload = [];
+          binOp = lhs: rhs: [];
         };
       };
 
