From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.lists: avoid O(n^2) tail recursion in compareLists
Date: Thu, 24 Dec 2026 11:51:49 +0000
Message-ID: <606872.patch.5d218ffaf3d0@nixpkgs.nixlore.dev>
In-Reply-To: <606872@nixpkgs.nixlore.dev>
References: <606872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606872/commits/5d218ffaf3d03a1fbf6f658bf19e920ef21f74b9
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224115149.Kwmuw0tmYtrCDJguKm4jCq_pPnnIz9HZgzEWQS231pE@z>

Assisted-by: Antigravity (Gemini)
---
 lib/lists.nix | 33 +++++++++++++++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 8d9ec38b9a28..6a7b37bf2144 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1450,7 +1450,36 @@ rec {
       let
         rel = cmp (head a) (head b);
       in
-      if rel == 0 then compareLists cmp (tail a) (tail b) else rel;
+      if rel != 0 then
+        rel
+      else
+        let
+          lenA = length a;
+          lenB = length b;
+        in
+        if lenA == 1 then
+          if lenB == 1 then 0 else -1
+        else if lenB == 1 then
+          1
+        else
+          let
+            minLen = if lenA < lenB then lenA else lenB;
+            go =
+              i:
+              if i == minLen then
+                if lenA < lenB then
+                  -1
+                else if lenA > lenB then
+                  1
+                else
+                  0
+              else
+                let
+                  r = cmp (elemAt a i) (elemAt b i);
+                in
+                if r == 0 then go (i + 1) else r;
+          in
+          go 1;
 
   /**
     Sort list using "Natural sorting".
@@ -2135,7 +2164,7 @@ rec {
     mutuallyExclusive :: [a] -> [a] -> Bool
     ```
   */
-  mutuallyExclusive = a: b: length a == 0 || !(any (x: elem x a) b);
+  mutuallyExclusive = a: b: a == [ ] || !(any (x: elem x a) b);
 
   /**
     Concatenate all attributes of an attribute set.
