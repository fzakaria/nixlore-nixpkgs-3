From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Wed, 15 Nov 2017 21:11:38 +0000
Message-ID: <31715.patch.05f5ab7ca1a0@nixpkgs.nixlore.dev>
In-Reply-To: <31715@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715/commits/05f5ab7ca1a06b1fc988c22be4c860fad454cdec
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- isStorePath now returns true for paths
- isPath returns true only when the type of value is path
- isInStore just asserts that the path is prefixed with store dir
---
 lib/default.nix |  2 +-
 lib/strings.nix | 48 ++++++++++++++++++++++++++++++++++++++++++++----
 lib/types.nix   |  3 +--
 3 files changed, 46 insertions(+), 7 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 3e30ec515fcb..ee40274b18a7 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -84,7 +84,7 @@ let
       toLower toUpper addContextFrom splitString removePrefix
       removeSuffix versionOlder versionAtLeast getVersion nameFromURL
       enableFeature fixedWidthString fixedWidthNumber isStorePath
-      toInt readPathsFromFile fileContents;
+      isInStore isPath toInt readPathsFromFile fileContents;
     inherit (stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (customisation) overrideDerivation makeOverridable
diff --git a/lib/strings.nix b/lib/strings.nix
index aca9ef45e615..2e9f526ba3f5 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -429,7 +429,7 @@ rec {
   */
   fixedWidthNumber = width: n: fixedWidthString width "0" (toString n);
 
-  /* Check whether a value is a store path.
+  /* Check whether a string or a path is a store path.
 
      Example:
        isStorePath "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/bin/python"
@@ -438,13 +438,53 @@ rec {
        => true
        isStorePath pkgs.python
        => true
+       isStorePath ./types.nix
+       => true
        isStorePath [] || isStorePath 42 || isStorePath {} || …
        => false
   */
   isStorePath = x:
-       builtins.isString x
-    && builtins.substring 0 1 (toString x) == "/"
-    && dirOf (builtins.toPath x) == builtins.storeDir;
+    let
+      toStringContext = y: "${y}";
+    in (builtins.isString x || isPath x)
+    && builtins.substring 0 1 (toStringContext x) == "/"
+    && dirOf (toStringContext x) == builtins.storeDir;
+
+  /* Check whether a string or a path is in the store.
+
+     Example:
+       isInStore "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/bin/python"
+       => true
+       isInStore "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11/"
+       => true
+       isInStore "/home/me/whatever.nix"
+       => false
+       isInStore ./types.nix
+       => true
+       isInStore (toString ./types.nix)
+       => false
+       isInStore [] || isInStore 42 || isInStore {} || …
+       => false
+  */
+  isInStore = s:
+      (builtins.isString s || isPath s)
+   && hasPrefix builtins.storeDir s;
+ 
+  /* Check whether a value is of type path.
+
+     Example:
+       isPath "./types.nix"
+       => false
+       isPath ./types.nix
+       => true
+       isPath [] || isPath 42 || isPath {} || …
+       => false
+  */
+  # Hacky: no isPath priomp
+  isPath = s:
+        (!builtins.isString s)
+     && (!builtins.isAttrs s)
+     && builtins.substring 0 1 (toString s) == "/";
 
   /* Convert string to int
      Obviously, it is a bit hacky to use fromJSON that way.
diff --git a/lib/types.nix b/lib/types.nix
index 46ed05d288f2..90b469795a2c 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -219,8 +219,7 @@ rec {
 
     path = mkOptionType {
       name = "path";
-      # Hacky: there is no ‘isPath’ primop.
-      check = x: builtins.substring 0 1 (toString x) == "/";
+      check = x: isString x || isPath x;
       merge = mergeOneOption;
     };
 
