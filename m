From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/attrsets: add setAttrInSetByPath
Date: Tue, 01 Mar 2016 01:22:24 +0000
Message-ID: <13587.patch.290cc3c2569f@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587/commits/290cc3c2569f84a47965e15ddf8b6d105ca33990
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and implement updateAttrByPath with it. The previous version with
recursiveUpdate went over the whole attrset, even though only one
element needs to be touched.
Thanks @aszlig for the input and the initial setAttrInSetByPath
implementation, which was refined later.

Adds tests for both functions.
---
 lib/attrsets.nix | 27 ++++++++++++++++++++-------
 lib/tests.nix    | 25 +++++++++++++++++++++++++
 2 files changed, 45 insertions(+), 7 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d2c67565e214..a8a15d421b7e 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -37,20 +37,33 @@ rec {
 
 
   /* Return nested attribute set in which an attribute is set.  For instance
-     ["x" "y"] applied with some value v returns `x.y = v;' */
+     ["x" "y"] applied with some value v returns `x.y = v;'
+     If you want to update a value in an existing attrset, use setAttrInSetByPath. */
   setAttrByPath = attrPath: value:
     if attrPath == [] then value
     else listToAttrs
       [ { name = head attrPath; value = setAttrByPath (tail attrPath) value; } ];
 
 
-  /* Map function f over the value of the attribute described by attrPath.
-     For instance, mapAttrByPath [ "x" "y" ] (a: a+1) { x.y = 1; } returns
+  /* Update attribute in set described by attrPath with value. If the attribute
+     doesn’t exist, it is created.
+     For instance, setAttrInSetByPath [ "x" "y" ] 5 { x.y = 3; } returns { x.y = 5; }
+     The function name was chosen because from setAttrByPath is already taken. */
+  setAttrInSetByPath = attrPath: value: set:
+    if attrPath == [] then value
+    else set // {
+      ${head attrPath} = let new = set.${head attrPath} or {}; in
+        setAttrInSetByPath (tail attrPath) value (optionalAttrs (isAttrs new) new);
+    };
+
+
+  /* Apply function f over the value of the attribute described by attrPath.
+     For instance, updateAttrByPath [ "x" "y" ] (a: a+1) 0 { x.y = 1; } returns
      { x.y = 2; }. If the path doesn’t exist the default value is used. */
-  mapAttrByPath = attrPath: f: default: e:
-    recursiveUpdate e
-      (setAttrByPath attrPath
-        (f (attrByPath attrPath default e)));
+  updateAttrByPath = attrPath: f: default: e:
+      (setAttrInSetByPath attrPath
+        (f (attrByPath attrPath default e))
+        e);
 
 
   /* Like attrByPath, but aborts if the attribute is missing. */
diff --git a/lib/tests.nix b/lib/tests.nix
index c3b8839fda95..7606aa76ee9a 100644
--- a/lib/tests.nix
+++ b/lib/tests.nix
@@ -130,4 +130,29 @@ runTests {
     expected = false;
   };
 
+  testSetAttrInSetByPathInsert = {
+    expr = setAttrInSetByPath ["a" "b"] 42 {};
+    expected = { a.b = 42; };
+  };
+
+  testSetAttrInSetByPathExisting = {
+    expr = setAttrInSetByPath ["a" "b"] 42 { a.b = 41; foo = "bar"; };
+    expected = { a.b = 42; foo = "bar"; };
+  };
+
+  testSetAttrInSetAttrByPathShorterPath = {
+    expr = setAttrInSetByPath ["a" "b"] 42 { a = 2; };
+    expected = { a.b = 42; };
+  };
+
+  testUpdateAttrByPath = {
+    expr = updateAttrByPath ["a" "b"] (a: a+1) 0 { a.b = 41; };
+    expected = { a.b = 42; };
+  };
+
+  testUpdateAttrByPathDefault = {
+    expr = updateAttrByPath ["a" "b"] (a: a+1) 41 {};
+    expected = { a.b = 42; };
+  };
+
 }
