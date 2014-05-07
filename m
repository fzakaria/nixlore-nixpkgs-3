From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] Allow __internal.check to depend on other config values
Date: Wed, 07 May 2014 22:07:24 +0000
Message-ID: <2563.patch.fc79b5aa8ebf@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563/commits/fc79b5aa8ebf553ab5c0d25023862a075a299590
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 40 +++++++++++++++++++++++-----------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 24caec9c3c06..44ce4ca71868 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -53,7 +53,11 @@ rec {
           __internal.args = args;
         };
       };
-      closed = closeModules (modules ++ [ internalModule ]) { inherit config options; lib = import ./.; };
+      closed = closeModules (modules ++ [ internalModule ]) {
+        inherit options;
+        config = config.value;
+        lib = import ./.;
+      };
       # Note: the list of modules is reversed to maintain backward
       # compatibility with the old module system.  Not sure if this is
       # the most sensible policy.
@@ -61,25 +65,27 @@ rec {
       # Traverse options and extract the option values into the final
       # config set.  At the same time, check whether all option
       # definitions have matching declarations.
-      # !!! __internal.check's value can't depend on any other config values
-      # without an infinite recursion. One way around this is to make the
-      # 'config' passed around to the modules be unconditionally unchecked,
-      # and only do the check in 'result'.
       config = yieldConfig prefix options;
       yieldConfig = prefix: set:
-        let res = removeAttrs (mapAttrs (n: v:
-          if isOption v then v.value
-          else yieldConfig (prefix ++ [n]) v) set) ["_definedNames"];
-        in
-        if options.__internal.check.value && set ? _definedNames then
-          fold (m: res:
+        let
+          maybeRecurse = removeAttrs (mapAttrs (n: v:
+            if isOption v then { inherit (v) value; checks = true; }
+            else yieldConfig (prefix ++ [n]) v) set) ["_definedNames"];
+
+          thisChecks = ! (set ? _definedNames) || (fold (m: res:
             fold (name: res:
-              if hasAttr name set then res else throw "The option `${showOption (prefix ++ [name])}' defined in `${m.file}' does not exist.")
-              res m.names)
-            res set._definedNames
-        else
-          res;
-      result = { inherit options config; };
+              (set ? ${name} || throw "The option `${showOption (prefix ++ [name])}' defined in `${m.file}' does not exist.") && res
+            ) res m.names)
+          true set._definedNames);
+        in {
+          value = mapAttrs (n: v: v.value) maybeRecurse;
+
+          checks = thisChecks && fold (n: res: maybeRecurse.${n}.checks && res) true (builtins.attrNames maybeRecurse);
+        };
+      result = {
+        inherit options;
+        config = if ! config.value.__internal.check || config.checks then config.value else abort;
+      };
     in result;
 
   /* Close a set of modules under the ‘imports’ relation. */
