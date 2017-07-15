From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] Generate the type automatically
Date: Sat, 15 Jul 2017 03:18:34 +0000
Message-ID: <27394.patch.32928039dc69@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/32928039dc69482ebbb20e71def4d47fea289360
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 8 +++++++-
 lib/docs.nix    | 1 -
 lib/lists.nix   | 3 ---
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index 6a816503d464..bcd723675177 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -22,7 +22,6 @@ let
         # MUST match lib/doc.nix's mkDoc function signaturex
         description,
         examples ? [],
-        type ? false,
         params ? [],
         return ? null
       }:
@@ -46,6 +45,13 @@ let
         </refsect1>
       '';
 
+      type = if return == null then ""
+        else lib.strings.concatMapStringsSep " -> "
+          (param: if builtins.match ".*->.*" param.type == []
+                  then "(${param.type})"
+                  else param.type)
+          (params ++ [return]);
+
       typeDocbook = if type == false then ""
         else ''
         <literal>${type}</literal>
diff --git a/lib/docs.nix b/lib/docs.nix
index 1c969b022033..38d64bbc1e53 100644
--- a/lib/docs.nix
+++ b/lib/docs.nix
@@ -7,7 +7,6 @@
         # MUST match doc/default.nix's docbookFromDoc function signature
         description,
         examples ? [],
-        type ? false,
         params ? [],
         return ? null
       }: x;
diff --git a/lib/lists.nix b/lib/lists.nix
index 5d652c014550..bfac44098b85 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -29,8 +29,6 @@ rec {
 
 
   docs.foldr = mkDoc {
-    type = "foldr :: (a -> b -> b) -> b -> [a] -> b";
-
     description = ''
       "Right fold" a binary function <literal>op</literal> between
       successive elements of <literal>list</literal> with
@@ -217,7 +215,6 @@ rec {
      predicate.
    '';
 
-   type = "(a -> Bool) -> a -> a -> [a] -> a";
    params = [
      (mkP "pred" "a -> Bool" "")
      (mkP "default" "a" "The default if <parameter>pred</parameter> never returns <literal>true</literal>")
