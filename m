From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets: optimize recursiveUpdate, concatMapAttrs, mergeAttrsList
Date: Thu, 24 Dec 2026 11:51:47 +0000
Message-ID: <606871.patch.6f191b40596b@nixpkgs.nixlore.dev>
In-Reply-To: <606871@nixpkgs.nixlore.dev>
References: <606871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606871/commits/6f191b40596bca74e3dcc948c1ed40c28b50d80f
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/attrsets.nix | 75 +++++++++++++++++++++++++++++++-----------------
 1 file changed, 49 insertions(+), 26 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 989e21157113..bae8ca0f0c55 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -371,11 +371,7 @@ rec {
 
     :::
   */
-  concatMapAttrs =
-    f: v:
-    listToAttrs (
-      concatLists (reverseList (mapAttrsToList (name: value: attrsToList (f name value)) v))
-    );
+  concatMapAttrs = f: v: mergeAttrsList (attrValues (mapAttrs f v));
 
   /**
     Update or set specific paths of an attribute set.
@@ -1609,15 +1605,25 @@ rec {
       binaryMerge =
         start: end:
         # assert start < end; # Invariant
-        if end - start == 1 then
+        let
+          len = end - start;
+        in
+        if len == 1 then
           # Base case - there will be exactly 1 element due to the invariant, in
           # which case we just return it directly
           elemAt list start
+        else if len == 2 then
+          elemAt list start // elemAt list (start + 1)
+        else if len == 3 then
+          elemAt list start // elemAt list (start + 1) // elemAt list (start + 2)
         else
-          # If there's at least 2 elements, split the range in two, recurse on each part and merge the result
+          # If there's at least 4 elements, split the range in two, recurse on each part and merge the result
           # Relies on floor for odd results
-          # The invariant is satisfied because each half will have at least 1 element
-          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end;
+          # The invariant is satisfied because each half will have at least 2 elements
+          let
+            mid = (start + end) / 2;
+          in
+          binaryMerge start mid // binaryMerge mid end;
     in
     if list == [ ] then
       # Calling binaryMerge as below would not satisfy its invariant
@@ -1698,22 +1704,28 @@ rec {
     :::
   */
   recursiveUpdateUntil =
-    pred: lhs: rhs:
+    pred:
     let
       f =
-        attrPath:
-        zipAttrsWith (
-          name: values:
-          let
-            here = attrPath ++ [ name ];
-          in
-          if length values == 1 || pred here (elemAt values 1) (head values) then
-            head values
-          else
-            f here values
-        );
+        attrPath: lhs: rhs:
+        let
+          shared = intersectAttrs lhs rhs;
+        in
+        if shared == { } then
+          lhs // rhs
+        else
+          lhs
+          // rhs
+          // mapAttrs (
+            name: rval:
+            let
+              here = attrPath ++ [ name ];
+              lval = lhs.${name};
+            in
+            if pred here lval rval then rval else f here lval rval
+          ) shared;
     in
-    f [ ] [ rhs lhs ];
+    f [ ];
 
   /**
     A recursive variant of the update operator `//`.  The recursion
@@ -1759,10 +1771,21 @@ rec {
   */
   recursiveUpdate =
     lhs: rhs:
-    recursiveUpdateUntil (
-      path: lhs: rhs:
-      !(isAttrs lhs && isAttrs rhs)
-    ) lhs rhs;
+    let
+      shared = intersectAttrs lhs rhs;
+    in
+    if shared == { } then
+      lhs // rhs
+    else
+      lhs
+      // rhs
+      // mapAttrs (
+        name: rval:
+        let
+          lval = lhs.${name};
+        in
+        if isAttrs lval && isAttrs rval then recursiveUpdate lval rval else rval
+      ) shared;
 
   /**
     Recurse into every attribute set of the first argument and check that:
