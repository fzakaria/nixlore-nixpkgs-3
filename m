From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Python: Add overrideAttrs attribute aliasing overridePythonAttrs
Date: Tue, 17 Mar 2020 10:03:43 +0000
Message-ID: <82772.patch.bfa1dd96e3dc@nixpkgs.nixlore.dev>
In-Reply-To: <82772@nixpkgs.nixlore.dev>
References: <82772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82772/commits/bfa1dd96e3dca0c38a66de253ca5f8da66a14abb
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make lib.makeOverridable use overridePythonAttrs by default.
---
 pkgs/top-level/python-packages.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7e892378000..0c366811345d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -28,18 +28,19 @@ let
 
   # Derivations built with `buildPythonPackage` can already be overriden with `override`, `overrideAttrs`, and `overrideDerivation`.
   # This function introduces `overridePythonAttrs` and it overrides the call to `buildPythonPackage`.
+  # It also aliases `overrideAttrs` to `overridePythonAttrs`
   makeOverridablePythonPackage = f: origArgs:
     let
       ff = f origArgs;
       overrideWith = newArgs: origArgs // (if pkgs.lib.isFunction newArgs then newArgs origArgs else newArgs);
+      overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+      attrs = {
+        inherit overridePythonAttrs;
+        overrideAttrs = overridePythonAttrs;
+      };
     in
-      if builtins.isAttrs ff then (ff // {
-        overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
-      })
-      else if builtins.isFunction ff then {
-        overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
-        __functor = self: ff;
-      }
+      if builtins.isAttrs ff then (ff // attrs)
+      else if builtins.isFunction ff then (attrs // { __functor = self: ff; })
       else ff;
 
   buildPythonPackage = makeOverridablePythonPackage ( makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
@@ -90,7 +91,7 @@ let
         # Remove Python prefix from name so we have a "normal" name.
         # While the prefix shows up in the store path, it won't be
         # used by `nix-env`.
-        name = removePythonPrefix oldAttrs.name;
+        name = removePythonPrefix (oldAttrs.name or "${oldAttrs.pname}-${oldAttrs.version}");
         pythonModule = false;
       };
     });
