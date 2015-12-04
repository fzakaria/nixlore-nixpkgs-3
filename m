From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add helper to lib/attrsets: hasAttrByPath
Date: Fri, 04 Dec 2015 15:21:42 +0000
Message-ID: <11455.patch.ce9605758882@nixpkgs.nixlore.dev>
In-Reply-To: <11455@nixpkgs.nixlore.dev>
References: <11455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11455/commits/ce96057588821156d08b48cf8647b6cb8730e63c
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 11 +++++++++++
 lib/tests.nix    | 10 ++++++++++
 2 files changed, 21 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 22ecc808679d..84f6cb3658b9 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -23,6 +23,17 @@ rec {
       then attrByPath (tail attrPath) default e.${attr}
       else default;
 
+  /* Return if an attribute from nested attribute set exists.
+     For instance ["x" "y"] applied to some set e returns true, if e.x.y exists. False
+     is returned otherwise. */
+  hasAttrByPath = attrPath: e:
+    let attr = head attrPath;
+    in
+      if attrPath == [] then true
+      else if e ? ${attr}
+      then hasAttrByPath (tail attrPath) e.${attr}
+      else false;
+
 
   /* Return nested attribute set in which an attribute is set.  For instance
      ["x" "y"] applied with some value v returns `x.y = v;' */
diff --git a/lib/tests.nix b/lib/tests.nix
index 1fb2cbf5b536..c3b8839fda95 100644
--- a/lib/tests.nix
+++ b/lib/tests.nix
@@ -120,4 +120,14 @@ runTests {
     expected = { success = false; value = false; };
   };
 
+  testHasAttrByPathTrue = {
+    expr = hasAttrByPath ["a" "b"] { a = { b = "yey"; }; };
+    expected = true;
+  };
+
+  testHasAttrByPathFalse = {
+    expr = hasAttrByPath ["a" "b"] { a = { c = "yey"; }; };
+    expected = false;
+  };
+
 }
