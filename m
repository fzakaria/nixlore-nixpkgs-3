From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.{or,and} -> lib.{bor,band}
Date: Wed, 03 May 2017 07:44:06 +0000
Message-ID: <25475.patch.cc3f339fd189@nixpkgs.nixlore.dev>
In-Reply-To: <25475@nixpkgs.nixlore.dev>
References: <25475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25475/commits/cc3f339fd1891c82f702eaa4d1f293287e6a3ca7
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `or` requires a special and hacky case on nix parser (because `or`
is also a keyword), which isn't worth the pain, given that this function
is hardly used in all of nixpkgs.
---
 lib/attrsets.nix | 4 ++--
 lib/options.nix  | 2 +-
 lib/tests.nix    | 6 ++----
 lib/trivial.nix  | 4 ++--
 4 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d2946f6ca9cb..faa2c6d2fc12 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -2,7 +2,7 @@
 
 let
   inherit (builtins) head tail length;
-  inherit (import ./trivial.nix) and or;
+  inherit (import ./trivial.nix) band bor;
   inherit (import ./default.nix) fold;
   inherit (import ./strings.nix) concatStringsSep;
   inherit (import ./lists.nix) concatMap concatLists all deepSeqList;
@@ -422,7 +422,7 @@ rec {
        => true
    */
   matchAttrs = pattern: attrs: assert isAttrs pattern;
-    fold and true (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:
+    fold band true (attrValues (zipAttrsWithNames (attrNames pattern) (n: values:
       let pat = head values; val = head (tail values); in
       if length values == 1 then false
       else if isAttrs pat then isAttrs val && matchAttrs pat val
diff --git a/lib/options.nix b/lib/options.nix
index 2092b65bbc3a..6799c5d3a264 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -54,7 +54,7 @@ rec {
     else if all isFunction list then x: mergeDefaultOption loc (map (f: f x) list)
     else if all isList list then concatLists list
     else if all isAttrs list then foldl' lib.mergeAttrs {} list
-    else if all isBool list then foldl' lib.or false list
+    else if all isBool list then foldl' lib.bor false list
     else if all isString list then lib.concatStrings list
     else if all isInt list && all (x: x == head list) list then head list
     else throw "Cannot merge definitions of `${showOption loc}' given in ${showFiles (getFiles defs)}.";
diff --git a/lib/tests.nix b/lib/tests.nix
index 995a743fe43f..d694af623492 100644
--- a/lib/tests.nix
+++ b/lib/tests.nix
@@ -16,15 +16,13 @@ runTests {
     expected = 2;
   };
 
-  /*
   testOr = {
-    expr = or true false;
+    expr = bor true false;
     expected = true;
   };
-  */
 
   testAnd = {
-    expr = and true false;
+    expr = band true false;
     expected = false;
   };
 
diff --git a/lib/trivial.nix b/lib/trivial.nix
index cec28b1a22b1..0dde7690f927 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -25,10 +25,10 @@ rec {
   concat = x: y: x ++ y;
 
   /* boolean “or” */
-  or = x: y: x || y;
+  bor = x: y: x || y;
 
   /* boolean “and” */
-  and = x: y: x && y;
+  band = x: y: x && y;
 
   /* Convert a boolean to a string.
      Note that toString on a bool returns "1" and "".
