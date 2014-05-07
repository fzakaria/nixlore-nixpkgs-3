From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Allow lib and import scope to be specified for evalModules
Date: Wed, 07 May 2014 22:07:26 +0000
Message-ID: <2563.patch.084a017df74d@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563/commits/084a017df74d8a246eed42946e567d1d402cb0de
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 70 ++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 57 insertions(+), 13 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 44ce4ca71868..d6d33e4bcd1c 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -29,23 +29,44 @@ rec {
         key = _file;
 
         options = {
-          __internal.args = mkOption {
-            description = "Arguments passed to each module.";
+          __internal = {
+            args = mkOption {
+              description = "Arguments passed to each module.";
 
-            # !!! Should this be types.uniq types.unspecified?
-            type = types.attrsOf types.unspecified;
+              type = types.attrsOf types.unspecified;
 
-            internal = true;
-          };
+              internal = true;
+            };
+
+            check = mkOption {
+              description = "Whether to check whether all option definitions have matching declarations.";
+
+              type = types.uniq types.bool;
+
+              internal = true;
+
+              default = check;
+            };
+
+            extraScope = mkOption {
+              description = "Extra variables to have in scope when importing modules.";
+
+              type = types.attrsOf types.unspecified;
+
+              internal = true;
+
+              default = {};
+            };
 
-          __internal.check = mkOption {
-            description = "Whether to check whether all option definitions have matching declarations.";
+            libPath = mkOption {
+              description = "The path of the lib to use for evaluation.";
 
-            type = types.uniq types.bool;
+              type = types.path;
 
-            internal = true;
+              default = ./.;
 
-            default = check;
+              internal = true;
+            };
           };
         };
 
@@ -84,9 +105,32 @@ rec {
         };
       result = {
         inherit options;
-        config = if ! config.value.__internal.check || config.checks then config.value else abort;
+        config = if ! config.value.__internal.check || config.checks then config.value else abort "Internal error!";
       };
-    in result;
+      needsReimport =
+        let
+          newLib = toString config.value.__internal.libPath;
+      in (newLib != toString ./. || (builtins ? scopedImport && config.value.__internal.extraScope != {})) &&
+        !(builtins.libReimported or false);
+      reimport =
+        let
+          scopedImport = builtins.scopedImport or (ignored: import);
+
+          newScope = {
+            libReimported = true;
+
+            import = scopedImport newScope;
+
+            scopedImport = attrs: scopedImport (newScope // attrs);
+
+            oldBuiltins = builtins;
+
+            builtins = builtins // (removeAttrs newScope [ "builtins" ]);
+          } // config.value.__internal.extraScope;
+        in (scopedImport newScope config.value.__internal.libPath).evalModules {
+          inherit modules prefix check args;
+        };
+    in if needsReimport then reimport else result;
 
   /* Close a set of modules under the ‘imports’ relation. */
   closeModules = modules: args:
