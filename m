From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets: optimize recursiveUpdate, concatMapAttrs, mergeAttrsList
Date: Thu, 24 Dec 2026 11:51:47 +0000
Message-ID: <606871.patch.bb4ee4f3be8b@nixpkgs.nixlore.dev>
In-Reply-To: <606871@nixpkgs.nixlore.dev>
References: <606871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606871/commits/bb4ee4f3be8b78767be088253e5b1057e360cfb2
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/attrsets.nix | 91 ++++++++++++++++++++++++++++++------------------
 1 file changed, 57 insertions(+), 34 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 989e21157113..66b0d9820ac3 100644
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
@@ -1604,26 +1600,36 @@ rec {
   mergeAttrsList =
     list:
     let
+      len = length list;
       # `binaryMerge start end` merges the elements at indices `index` of `list` such that `start <= index < end`
+      # Invariant: end - start >= 2
       # Type: Int -> Int -> AttrSet
       binaryMerge =
         start: end:
-        # assert start < end; # Invariant
-        if end - start == 1 then
-          # Base case - there will be exactly 1 element due to the invariant, in
-          # which case we just return it directly
-          elemAt list start
+        let
+          count = end - start;
+        in
+        if count == 2 then
+          elemAt list start // elemAt list (start + 1)
+        else if count == 3 then
+          elemAt list start // elemAt list (start + 1) // elemAt list (start + 2)
         else
-          # If there's at least 2 elements, split the range in two, recurse on each part and merge the result
-          # Relies on floor for odd results
-          # The invariant is satisfied because each half will have at least 1 element
-          binaryMerge start ((start + end) / 2) // binaryMerge ((start + end) / 2) end;
+          # With at least 4 elements, each half has at least 2 elements
+          let
+            mid = (start + end) / 2;
+          in
+          binaryMerge start mid // binaryMerge mid end;
     in
-    if list == [ ] then
-      # Calling binaryMerge as below would not satisfy its invariant
+    if len == 0 then
       { }
+    else if len == 1 then
+      head list
+    else if len == 2 then
+      elemAt list 0 // elemAt list 1
+    else if len == 3 then
+      elemAt list 0 // elemAt list 1 // elemAt list 2
     else
-      binaryMerge 0 (length list);
+      binaryMerge 0 len;
 
   /**
     Update `lhs` so that `rhs` wins for any given attribute path that occurs in both.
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
