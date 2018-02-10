From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/55] lib strings: factor code
Date: Sat, 10 Feb 2018 22:15:10 +0000
Message-ID: <34823.patch.83c8b5175623@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/83c8b51756233ce069036f04513fc0f8e4622065
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix   | 11 +++++++++++
 lib/strings.nix | 22 +++++-----------------
 2 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index 8f67c6bb0ca3..cd4e05740811 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -154,6 +154,17 @@ rec {
     let found = filter pred list;
     in if found == [] then default else head found;
 
+  /* Find the index of the first element in the list matching the specified
+     predicate or return -1 if no such element exists.
+  */
+  findFirstIndex = pred: list:
+    if list == [] then -1
+    else if pred (head list) then 0
+    else
+      let i = findFirstIndex pred (tail list); in
+      if i == -1 then -1
+      else i + 1;
+
   /* Return true iff function `pred' returns true for at least element
      of `list'.
 
diff --git a/lib/strings.nix b/lib/strings.nix
index a70028b0d828..8fc2959bb609 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -244,6 +244,7 @@ rec {
   # Case conversion utilities.
   lowerChars = stringToCharacters "abcdefghijklmnopqrstuvwxyz";
   upperChars = stringToCharacters "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
+  hexDigits  = stringToCharacters "0123456789abcdef";
 
   /* Converts an ASCII string to lower-case.
 
@@ -513,23 +514,10 @@ rec {
     let
       chars = stringToCharacters (toLower hex);
       digitConv = d:
-        if d == "0" then 0
-        else if d == "1" then 1
-        else if d == "2" then 2
-        else if d == "3" then 3
-        else if d == "4" then 4
-        else if d == "5" then 5
-        else if d == "6" then 6
-        else if d == "7" then 7
-        else if d == "8" then 8
-        else if d == "9" then 9
-        else if d == "a" then 10
-        else if d == "b" then 11
-        else if d == "c" then 12
-        else if d == "d" then 13
-        else if d == "e" then 14
-        else if d == "f" then 15
-        else throw "Could not read ${hex} as an hexadecimal number.";
+        let i = lib.findFirstIndex (x: x == d) hexDigits; in
+        if i == "default"
+        then throw "Could not read ${hex} as an hexadecimal number."
+        else i;
       ints = map digitConv chars;
     in
       lib.foldl (a: b: a * 16 + b) 0 ints;
