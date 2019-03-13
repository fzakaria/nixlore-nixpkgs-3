From: "Tom Smeets" <tom@tsmeets.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/attrsets: add mapAttrsToString and mapAttrsToStringSep
Date: Wed, 13 Mar 2019 13:54:52 +0000
Message-ID: <57584.patch.409f6ae66bc7@nixpkgs.nixlore.dev>
In-Reply-To: <57584@nixpkgs.nixlore.dev>
References: <57584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57584/commits/409f6ae66bc7bec829ca85ed200feb2221b03feb
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 26 +++++++++++++++++++++++++-
 lib/default.nix  |  3 ++-
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d374d229f597..3d6e0986ef86 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -4,7 +4,7 @@
 let
   inherit (builtins) head tail length;
   inherit (lib.trivial) and;
-  inherit (lib.strings) concatStringsSep;
+  inherit (lib.strings) concatStrings concatStringsSep;
   inherit (lib.lists) fold concatMap concatLists;
 in
 
@@ -234,6 +234,30 @@ rec {
     map (name: f name attrs.${name}) (attrNames attrs);
 
 
+  /* Call a function for each attribute in the given set and
+     concatenate the returned strings.
+
+     Example:
+       mapAttrsToString (name: value: name + value)
+          { x = "a"; y = "b"; }
+       => "xayb"
+  */
+  mapAttrsToString = f: attrs:
+    concatStrings (mapAttrsToList f attrs);
+
+
+  /* Call a function for each attribute in the given set and
+     concatenate the returned strings with a separator between each element.
+
+     Example:
+       mapAttrsToStringSep "," (name: value: name + value)
+          { x = "a"; y = "b"; }
+       => "xa,yb"
+  */
+  mapAttrsToStringSep = sep: f: attrs:
+    concatStringsSep sep (mapAttrsToList f attrs);
+
+
   /* Like `mapAttrs', except that it recursively applies itself to
      attribute sets.  Also, the first argument of the argument
      function is a *list* of the names of the containing attributes.
diff --git a/lib/default.nix b/lib/default.nix
index dbb90081b2c3..0ff3ea58f527 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -66,7 +66,8 @@ let
     inherit (attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
-      mapAttrs' mapAttrsToList mapAttrsRecursive mapAttrsRecursiveCond
+      mapAttrs' mapAttrsToList mapAttrsToString mapAttrsToStringSep
+      mapAttrsRecursive mapAttrsRecursiveCond
       genAttrs isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
