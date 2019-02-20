From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib: generalize callPackageWith and callPackagesWith, add makeOverridableWithUseFlags
Date: Wed, 20 Feb 2019 22:00:57 +0000
Message-ID: <56110.patch.f5c886ef20f0@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110/commits/f5c886ef20f0ec99cdb02dd901e27cad08e3364d
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 25 +++++++++++++++++++++----
 lib/default.nix       |  7 +++++--
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 1f5eb0d11e8b..e7455f8c2ca3 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -83,6 +83,21 @@ rec {
       }
       else ff;
 
+  /* This function applies use-flags to packages of the following form
+
+       { stdenv, ... }:
+       { useFlag ? true, ... }:
+       stdenv.mkDerivation { };
+
+     while keeping the rest of makeOverridable mechanics intact.
+  */
+  makeOverridableWithUseFlags = useFlags: f: origArgs:
+    let
+      ff = f origArgs;
+      use = builtins.intersectAttrs (lib.functionArgs ff) useFlags;
+    in if lib.isFunction ff
+       then makeOverridable (origArgs: f origArgs use) origArgs
+       else makeOverridable f origArgs;
 
   /* Call the package function in the file `fn' with the required
     arguments automatically.  The function is called with the
@@ -105,25 +120,27 @@ rec {
         enableX11 = true;
       };
   */
-  callPackageWith = autoArgs: fn: args:
+  callPackageWith' = makeOverridableFun: autoArgs: fn: args:
     let
       f = if lib.isFunction fn then fn else import fn;
       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
-    in makeOverridable f (auto // args);
+    in makeOverridableFun f (auto // args);
 
+  callPackageWith = callPackageWith' makeOverridable;
 
   /* Like callPackage, but for a function that returns an attribute
      set of derivations. The override function is added to the
      individual attributes. */
-  callPackagesWith = autoArgs: fn: args:
+  callPackagesWith' = makeOverridableFun: autoArgs: fn: args:
     let
       f = if lib.isFunction fn then fn else import fn;
       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
       origArgs = auto // args;
       pkgs = f origArgs;
-      mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
+      mkAttrOverridable = name: _: makeOverridableFun (newArgs: (f newArgs).${name}) origArgs;
     in lib.mapAttrs mkAttrOverridable pkgs;
 
+  callPackagesWith = callPackagesWith' makeOverridable;
 
   /* Add attributes to each output of a derivation without changing
      the derivation itself and check a given condition when evaluating. */
diff --git a/lib/default.nix b/lib/default.nix
index d400907ebb0c..8c1d7284dda4 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -90,8 +90,11 @@ let
       toInt readPathsFromFile fileContents;
     inherit (stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
-    inherit (customisation) overrideDerivation makeOverridable
-      callPackageWith callPackagesWith extendDerivation hydraJob
+    inherit (customisation) overrideDerivation
+      makeOverridable makeOverridableWithUseFlags
+      callPackageWith' callPackageWith
+      callPackagesWith' callPackagesWith
+      extendDerivation hydraJob
       makeScope;
     inherit (meta) addMetaAttrs dontDistribute setName updateName
       appendToName mapDerivationAttrset setPrio lowPrio lowPrioSet hiPrio
