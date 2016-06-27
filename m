From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: add findFirstIndex
Date: Mon, 27 Jun 2016 19:08:41 +0000
Message-ID: <16559.patch.554cf6da0330@nixpkgs.nixlore.dev>
In-Reply-To: <16559@nixpkgs.nixlore.dev>
References: <16559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16559/commits/554cf6da0330054957c7d3be70346d5c526ad74d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/lib/lists.nix b/lib/lists.nix
index c810c8c2f5fc..ce4ee07cd176 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -131,6 +131,22 @@ rec {
     let found = filter pred list;
     in if found == [] then default else head found;
 
+  /* Find the index of the first element in the list matching the specified
+     predicate or returns null if no such element exists.
+
+     Example:
+       findFirstIndex (x: x > 3) [ 1 6 4 ]
+       => 1
+  */
+  findFirstIndex = pred: list:
+    # Poor man's Either via a list.
+    let searchFun = old: curr:
+          if isList old then old
+            else if pred curr then [old]
+            else old + 1;
+        res = foldl searchFun 0 list;
+    in if isList res then elemAt res 0 else null;
+
   /* Return true iff function `pred' returns true for at least element
      of `list'.
 
