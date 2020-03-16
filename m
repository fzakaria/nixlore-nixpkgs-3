From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib/modules: Scope module evaluation variables more tightly
Date: Mon, 16 Mar 2020 19:03:42 +0000
Message-ID: <82743.patch.b02a3d7b0808@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743/commits/b02a3d7b0808eb7f31713488af68c7f7997e77cf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a purely cosmetic change so it's easier to see dependencies
between variables.
---
 lib/modules.nix | 59 ++++++++++++++++++++++++++-----------------------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index c18fec66c705..c8f832a00f0c 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -65,34 +65,37 @@ rec {
         };
       };
 
-      collected = collectModules
-        (specialArgs.modulesPath or "")
-        (modules ++ [ internalModule ])
-        ({ inherit config options lib; } // specialArgs);
-
-      options = mergeModules prefix (reverseList collected);
-
-      # Traverse options and extract the option values into the final
-      # config set.  At the same time, check whether all option
-      # definitions have matching declarations.
-      # !!! _module.check's value can't depend on any other config values
-      # without an infinite recursion. One way around this is to make the
-      # 'config' passed around to the modules be unconditionally unchecked,
-      # and only do the check in 'result'.
-      config = yieldConfig prefix options;
-      yieldConfig = prefix: set:
-        let res = removeAttrs (mapAttrs (n: v:
-          if isOption v then v.value
-          else yieldConfig (prefix ++ [n]) v) set) ["_definedNames"];
-        in
-        if options._module.check.value && set ? _definedNames then
-          foldl' (res: m:
-            foldl' (res: name:
-              if set ? ${name} then res else throw "The option `${showOption (prefix ++ [name])}' defined in `${m.file}' does not exist.")
-              res m.names)
-            res set._definedNames
-        else
-          res;
+      options =
+        let collected = collectModules
+          (specialArgs.modulesPath or "")
+          (modules ++ [ internalModule ])
+          ({ inherit lib options config; } // specialArgs);
+        in mergeModules prefix (reverseList collected);
+
+      config =
+        let
+          # Traverse options and extract the option values into the final
+          # config set.  At the same time, check whether all option
+          # definitions have matching declarations.
+          # !!! _module.check's value can't depend on any other config values
+          # without an infinite recursion. One way around this is to make the
+          # 'config' passed around to the modules be unconditionally unchecked,
+          # and only do the check in 'result'.
+          yieldConfig = prefix: set:
+            let res = removeAttrs (mapAttrs (n: v:
+              if isOption v then v.value
+              else yieldConfig (prefix ++ [n]) v) set) ["_definedNames"];
+            in
+            if options._module.check.value && set ? _definedNames then
+              foldl' (res: m:
+                foldl' (res: name:
+                  if set ? ${name} then res else throw "The option `${showOption (prefix ++ [name])}' defined in `${m.file}' does not exist.")
+                  res m.names)
+                res set._definedNames
+            else
+              res;
+        in yieldConfig prefix options;
+
       result = {
         inherit options;
         config = removeAttrs config [ "_module" ];
