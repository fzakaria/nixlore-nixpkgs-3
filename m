From: "Kim Burgess" <kim@acaprojects.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib: implement `compose` and `pipe`
Date: Wed, 04 Apr 2018 09:22:40 +0000
Message-ID: <38422.patch.906db63057b3@nixpkgs.nixlore.dev>
In-Reply-To: <38422@nixpkgs.nixlore.dev>
References: <38422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38422/commits/906db63057b34e1b02f149bc4ffea863957534f9
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide base functions for function composition.
---
 lib/default.nix |  4 ++--
 lib/trivial.nix | 12 ++++++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index cbe0a0ba21b5..c52706e3d30c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -54,8 +54,8 @@ let
       getAttr hasAttr head isAttrs isBool isInt isList
       isString length lessThan listToAttrs pathExists readFile
       replaceStrings seq stringLength sub substring tail;
-    inherit (trivial) id const concat or and boolToString mergeAttrs
-      flip mapNullable inNixShell min max importJSON warn info
+    inherit (trivial) id const compose pipe concat or and boolToString
+      mergeAttrs flip mapNullable inNixShell min max importJSON warn info
       nixpkgsVersion mod compare splitByAndCompare
       functionArgs setFunctionArgs isFunction;
 
diff --git a/lib/trivial.nix b/lib/trivial.nix
index a928e1dbca98..a140e4d1c23a 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -19,6 +19,18 @@ rec {
   */
   const = x: y: x;
 
+  /* Right-to-left composition of a pair of unary functions.
+
+     Type: compose :: (b -> c) -> (a -> b) -> a -> c
+  */
+  compose = f: g: x: f (g x);
+
+  /* Perform a left-to-right composition across a list of functions.
+
+     Type: pipe :: [(a -> b), (b -> c), ..., (y -> z)] -> a -> z
+  */
+  pipe = builtins.foldl' (flip compose) id;
+
 
   ## Named versions corresponding to some builtin operators.
 
