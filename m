From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.lists: avoid O(n^2) tail recursion in compareLists
Date: Thu, 24 Dec 2026 11:51:49 +0000
Message-ID: <606872.patch.af72fdb69875@nixpkgs.nixlore.dev>
In-Reply-To: <606872@nixpkgs.nixlore.dev>
References: <606872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606872/commits/af72fdb698755a56dbce01eff219629d68826d73
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/lists.nix | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 8d9ec38b9a28..17433f57e352 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1442,15 +1442,26 @@ rec {
   */
   compareLists =
     cmp: a: b:
-    if a == [ ] then
-      if b == [ ] then 0 else -1
-    else if b == [ ] then
-      1
-    else
-      let
-        rel = cmp (head a) (head b);
-      in
-      if rel == 0 then compareLists cmp (tail a) (tail b) else rel;
+    let
+      lenA = length a;
+      lenB = length b;
+      minLen = if lenA < lenB then lenA else lenB;
+      go =
+        i:
+        if i == minLen then
+          if lenA < lenB then
+            -1
+          else if lenA > lenB then
+            1
+          else
+            0
+        else
+          let
+            rel = cmp (elemAt a i) (elemAt b i);
+          in
+          if rel == 0 then go (i + 1) else rel;
+    in
+    go 0;
 
   /**
     Sort list using "Natural sorting".
@@ -2135,7 +2146,7 @@ rec {
     mutuallyExclusive :: [a] -> [a] -> Bool
     ```
   */
-  mutuallyExclusive = a: b: length a == 0 || !(any (x: elem x a) b);
+  mutuallyExclusive = a: b: a == [ ] || !(any (x: elem x a) b);
 
   /**
     Concatenate all attributes of an attribute set.
