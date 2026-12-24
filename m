From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings: avoid O(n^2) concat in normalizePath and intermediate attrset in escapeURL
Date: Thu, 24 Dec 2026 11:51:51 +0000
Message-ID: <606873.patch.3f57a3d9dd75@nixpkgs.nixlore.dev>
In-Reply-To: <606873@nixpkgs.nixlore.dev>
References: <606873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606873/commits/3f57a3d9dd75e0eebfcd24cda11cef31a0ec4762
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 lib/strings.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index b917772015f7..b04ec006f7e7 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -764,16 +764,13 @@ rec {
     :::
   */
   normalizePath =
-    let
-      startsWithSlash = hasSuffix "/";
-    in
     s:
     if isPath s then
       throw ''
         lib.strings.normalizePath: The argument (${toString s}) is a path value, but only strings are supported.
             Path values are always normalised in Nix, so there's no need to call this function on them.''
     else
-      foldl' (x: y: if y == "/" && startsWithSlash x then x else x + y) "" (stringToCharacters s);
+      addContextFrom s (concatStringsSep "/" (filter isString (split "/+" s)));
 
   /**
     Depending on the boolean `cond`, return either the given string
@@ -1218,7 +1215,7 @@ rec {
       toEscape = removeAttrs asciiTable unreserved;
     in
     replaceStrings (attrNames toEscape) (
-      mapAttrsToList (_: c: "%${fixedWidthString 2 "0" (toHexString c)}") toEscape
+      map (c: "%${fixedWidthString 2 "0" (toHexString c)}") (attrValues toEscape)
     );
 
   /**
@@ -1697,7 +1694,7 @@ rec {
           ) true) separators
         );
 
-        first = if length parts > 0 then toLower (head parts) else "";
+        first = if parts != [ ] then toLower (head parts) else "";
         rest = if length parts > 1 then map toSentenceCase (tail parts) else [ ];
       in
       concatStrings ([ first ] ++ rest);
