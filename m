From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a bindAttrs to lib
Date: Mon, 25 Mar 2019 02:22:40 +0000
Message-ID: <58205.c476032637@nixpkgs.nixlore.dev>
In-Reply-To: <58205@nixpkgs.nixlore.dev>
References: <58205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58205#issuecomment-476032637
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went forward and implemented the proposal. I've made `bindAttrs` strict in keys, because It doesn't make much sense to optimize for laziness here (or is there?). Because of that many functions become strict in keys:
```diff
diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d374d229f59..19724cae6f4 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -114,6 +114,10 @@ rec {
     (attr: l: concatLists (map (s: if s ? ${attr} then [s.${attr}] else []) l));
 
 
+  bindAttrs = f: attrs:
+    # strict keys
+    builtins.foldl' (a: b: a // f b attrs.${b}) {} (attrNames attrs);
+
   /* Filter an attribute set by removing all attributes for which the
      given predicate return false.
 
@@ -121,8 +125,8 @@ rec {
        filterAttrs (n: v: n == "foo") { foo = 1; bar = 2; }
        => { foo = 1; }
   */
-  filterAttrs = pred: set:
-    listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
+  filterAttrs = pred: attrs:
+    bindAttrs (n: v: if pred n v then { "${n}" = v; } else {}) attrs;
 
 
   /* Filter an attribute set recursively by removing all attributes for
@@ -132,18 +136,12 @@ rec {
        filterAttrsRecursive (n: v: v != null) { foo = { bar = null; }; }
        => { foo = {}; }
   */
-  filterAttrsRecursive = pred: set:
-    listToAttrs (
-      concatMap (name:
-        let v = set.${name}; in
-        if pred name v then [
-          (nameValuePair name (
-            if isAttrs v then filterAttrsRecursive pred v
-            else v
-          ))
-        ] else []
-      ) (attrNames set)
-    );
+  filterAttrsRecursive = pred: attrs:
+    bindAttrs (n: v:
+      if pred n v then {
+        "${n}" = if isAttrs v then filterAttrsRecursive pred v else v;
+      } else {}
+    ) attrs;
 
   /* Apply fold functions to values grouped by key.
 
@@ -206,7 +204,7 @@ rec {
   */
   mapAttrs = builtins.mapAttrs or
     (f: set:
-      listToAttrs (map (attr: { name = attr; value = f attr set.${attr}; }) (attrNames set)));
+      bindAttrs (n: v: { "${n}" = f n v; }) set);
 
 
   /* Like `mapAttrs', but allows the name of each attribute to be
@@ -219,7 +217,7 @@ rec {
        => { foo_x = "bar-a"; foo_y = "bar-b"; }
   */
   mapAttrs' = f: set:
-    listToAttrs (map (attr: f attr set.${attr}) (attrNames set));
+    bindAttrs (n: v: with f n v; { "${name}" = value; }) set;
 
 
   /* Call a function for each attribute in the given set and return
@@ -231,8 +229,7 @@ rec {
        => [ "xa" "yb" ]
   */
   mapAttrsToList = f: attrs:
-    map (name: f name attrs.${name}) (attrNames attrs);
-
+    attrValues (mapAttrs f attrs);
 
   /* Like `mapAttrs', except that it recursively applies itself to
      attribute sets.  Also, the first argument of the argument
@@ -268,17 +265,17 @@ rec {
          (x: ... do something ...)
          attrs
   */
-  mapAttrsRecursiveCond = cond: f: set:
+  mapAttrsRecursiveCond = cond: f: attrs:
     let
       recurse = path: set:
-        let
-          g =
-            name: value:
-            if isAttrs value && cond value
-              then recurse (path ++ [name]) value
-              else f (path ++ [name]) value;
-        in mapAttrs g set;
-    in recurse [] set;
+        bindAttrs (n: v:
+          if isAttrs v && cond v then {
+            "${n}" = recurse (path ++ [n]) v;
+          } else {
+            "${n}" = f (path ++ [n]) v;
+          }
+        ) set;
+    in recurse [] attrs;
 
 
   /* Generate an attribute set by mapping a function over a list of
@@ -289,7 +286,7 @@ rec {
        => { foo = "x_foo"; bar = "x_bar"; }
   */
   genAttrs = names: f:
-    listToAttrs (map (n: nameValuePair n (f n)) names);
+    builtins.foldl' (a: b: a // { "${b}" = f b; }) {} names;
 
 
   /* Check whether the argument is a derivation. Any set with
@@ -302,7 +299,7 @@ rec {
        isDerivation "foobar"
        => false
   */
-  isDerivation = x: isAttrs x && x ? type && x.type == "derivation";
+  isDerivation = x: isAttrs x && x.type or "" == "derivation";
 
   /* Converts a store path to a fake derivation. */
   toDerivation = path:
```
