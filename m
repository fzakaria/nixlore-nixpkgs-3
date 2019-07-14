From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] rename foreach -> forEach
Date: Sun, 14 Jul 2019 10:52:51 +0000
Message-ID: <64723.patch.d0413360d3a6@nixpkgs.nixlore.dev>
In-Reply-To: <64723@nixpkgs.nixlore.dev>
References: <64723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64723/commits/d0413360d3a6c51dc56d4ce0ab07ad4678a83ada
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index f9953720ee10..e4fcf959b60c 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -24,15 +24,15 @@ rec {
   /*  Apply the function to each element in the list. Same as `map`, but arguments
       flipped.
 
-      Type: foreach :: [a] -> (a -> b) -> [b]
+      Type: forEach :: [a] -> (a -> b) -> [b]
 
       Example:
-        foreach [ 1 2 ] (x:
+        forEach [ 1 2 ] (x:
           toString x
         )
         => [ "1" "2" ]
   */
-  foreach = xs: f: map f xs;
+  forEach = xs: f: map f xs;
 
   /* “right fold” a binary function `op` between successive elements of
      `list` with `nul' as the starting value, i.e.,
