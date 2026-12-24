From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.lists.allUnique: add O(n log n) groupBy fast path for string lists
Date: Thu, 24 Dec 2026 11:51:50 +0000
Message-ID: <606872.patch.590bb97ba741@nixpkgs.nixlore.dev>
In-Reply-To: <606872@nixpkgs.nixlore.dev>
References: <606872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606872/commits/590bb97ba7414f55e7e5fec70226b5dd18bb57a7
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix      |  8 +++++++-
 lib/tests/misc.nix | 21 +++++++++++++++++++++
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 6a7b37bf2144..1ba527e8340d 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -2074,7 +2074,13 @@ rec {
 
     :::
   */
-  allUnique = list: (length (unique list) == length list);
+  allUnique =
+    list:
+    if builtins.all builtins.isString list then
+      length (builtins.attrNames (builtins.groupBy builtins.unsafeDiscardStringContext list))
+      == length list
+    else
+      length (unique list) == length list;
 
   /**
     Intersects list `list1` and another list (`list2`).
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e44bf7cee071..b7cfec2453c8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2249,6 +2249,27 @@ runTests {
     ];
     expected = false;
   };
+  testAllUnique_strings_true = {
+    expr = allUnique [
+      ""
+      "a"
+      "b"
+      "c"
+    ];
+    expected = true;
+  };
+  testAllUnique_strings_false = {
+    expr = allUnique [
+      ""
+      "a"
+      ""
+    ];
+    expected = false;
+  };
+  testAllUnique_empty = {
+    expr = allUnique [ ];
+    expected = true;
+  };
 
   testUniqueStrings_empty = {
     expr = uniqueStrings [ ];
