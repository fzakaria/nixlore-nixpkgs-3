From: "Chloe Kever" <lolbummer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Fri, 06 Dec 2019 13:08:38 +0000
Message-ID: <75101.patch.2dc54a6185df@nixpkgs.nixlore.dev>
In-Reply-To: <75101@nixpkgs.nixlore.dev>
References: <75101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75101/commits/2dc54a6185df2e35e95d625d8b141d14b10d6fbb
X-GitHub-Login: pinktrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`intersperse` is defined within `lib.strings` yet does not work for
strings, only lists. Furthermore, it only returns a list. There is no
sense in a function that only works with lists being in the strings
library.
---
 lib/lists.nix   | 17 +++++++++++++++++
 lib/strings.nix | 17 -----------------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index f9f30412770a..7639fb57cb79 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -393,6 +393,23 @@ rec {
   reverseList = xs:
     let l = length xs; in genList (n: elemAt xs (l - n - 1)) l;
 
+  /* Place an element between each element of a list
+
+     Type: intersperse :: a -> [a] -> [a]
+
+     Example:
+       intersperse "/" ["usr" "local" "bin"]
+       => ["usr" "/" "local" "/" "bin"].
+  */
+  intersperse =
+    # Separator to add between elements
+    separator:
+    # Input list
+    list:
+    if list == [] || length list == 1
+    then list
+    else tail (lib.concatMap (x: [separator x]) list);
+
   /* Depth-First Search (DFS) for lists `list != []`.
 
      `before a b == true` means that `b` depends on `a` (there's an
diff --git a/lib/strings.nix b/lib/strings.nix
index 6dbb3d3a3e8b..cb955f0c75aa 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -41,23 +41,6 @@ rec {
   */
   concatImapStrings = f: list: concatStrings (lib.imap1 f list);
 
-  /* Place an element between each element of a list
-
-     Type: intersperse :: a -> [a] -> [a]
-
-     Example:
-       intersperse "/" ["usr" "local" "bin"]
-       => ["usr" "/" "local" "/" "bin"].
-  */
-  intersperse =
-    # Separator to add between elements
-    separator:
-    # Input list
-    list:
-    if list == [] || length list == 1
-    then list
-    else tail (lib.concatMap (x: [separator x]) list);
-
   /* Concatenate a list of strings with a separator between each element
 
      Type: concatStringsSep :: string -> [string] -> string
