From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] Document an attrset function
Date: Sat, 15 Jul 2017 03:18:40 +0000
Message-ID: <27394.patch.a9b147ab9009@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/a9b147ab9009801eb7851510ab0b0955cddceeb1
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 47 +++++++++++++++++++++++++++++++----------------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 19218cfe8ecb..ce1da02c3b84 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -6,6 +6,7 @@ let
   inherit (lib.trivial) and or;
   inherit (lib.strings) concatStringsSep;
   inherit (lib.lists) fold concatMap concatLists all deepSeqList;
+  inherit (lib.docs) mkDoc mkP mkR;
 in
 
 rec {
@@ -150,22 +151,36 @@ rec {
     ) {} list_of_attrs;
 
 
-  /* Recursively collect sets that verify a given predicate named `pred'
-     from the set `attrs'.  The recursion is stopped when the predicate is
-     verified.
-
-     Type:
-       collect ::
-         (AttrSet -> Bool) -> AttrSet -> [x]
-
-     Example:
-       collect isList { a = { b = ["b"]; }; c = [1]; }
-       => [["b"] [1]]
-
-       collect (x: x ? outPath)
-          { a = { outPath = "a/"; }; b = { outPath = "b/"; }; }
-       => [{ outPath = "a/"; } { outPath = "b/"; }]
-  */
+  docs.collect = mkDoc {
+    description = ''
+      Recursively collect sets that verify a given predicate named
+      <parameter>pred</parameter> from the set
+      <parameter>attrs</parameter>. The recursion is stopped when the
+      predicate is verified.
+    '';
+
+    params = [
+      (mkP "pred" "AttrSet -> Bool" "")
+      (mkP "attrs" "AttrSet" "")
+    ];
+    return = mkR "[x]" "";
+
+    examples = [
+      { title = "Collect all values in the AttrSet which is a list.";
+        body = ''
+          collect isList { a = { b = ["b"]; }; c = [1]; }
+          => [["b"] [1]]
+        '';
+      }
+      { title = "Collect all AttrSets with an attribute named outPath.";
+        body = ''
+          collect (x: x ? outPath)
+             { a = { outPath = "a/"; }; b = { outPath = "b/"; }; }
+          => [{ outPath = "a/"; } { outPath = "b/"; }]
+        '';
+      }
+    ];
+  };
   collect = pred: attrs:
     if pred attrs then
       [ attrs ]
