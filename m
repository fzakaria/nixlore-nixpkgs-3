From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/generators: mkKeyValueLine -> mkKeyValueLine
Date: Mon, 05 Dec 2016 12:40:58 +0000
Message-ID: <20920.patch.75c7a094b9df@nixpkgs.nixlore.dev>
In-Reply-To: <20920@nixpkgs.nixlore.dev>
References: <20920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20920/commits/75c7a094b9df02bf8a6a4c80470fd138495e23db
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename, since the previous name was potentially confusing.
---
 lib/generators.nix | 8 ++++----
 lib/tests.nix      | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 2c0cf5775f47..4d3c920b0ae3 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -21,10 +21,10 @@ rec {
    * character sep. If sep appears in k, it is escaped.
    * Helper for synaxes with different separators.
    *
-   * mkKeyValueLine ":" "f:oo" "bar"
+   * mkKeyValueDefault ":" "f:oo" "bar"
    * > "f\:oo:bar"
    */
-  mkKeyValueLine = sep: k: v:
+  mkKeyValueDefault = sep: k: v:
     "${libStr.escape [sep] k}${sep}${toString v}";
 
 
@@ -33,7 +33,7 @@ rec {
    * mkKeyValue is the same as in toINI.
    */
   toKeyValue = {
-    mkKeyValue ? mkKeyValueLine "="
+    mkKeyValue ? mkKeyValueDefault "="
   }: attrs:
     let mkLine = k: v: mkKeyValue k v + "\n";
     in libStr.concatStrings (libAttr.mapAttrsToList mkLine attrs);
@@ -63,7 +63,7 @@ rec {
     # apply transformations (e.g. escapes) to section names
     mkSectionName ? (name: libStr.escape [ "[" "]" ] name),
     # format a setting line from key and value
-    mkKeyValue    ? mkKeyValueLine "="
+    mkKeyValue    ? mkKeyValueDefault "="
   }: attrsOfAttrs:
     let
         # map function to string for each key val
diff --git a/lib/tests.nix b/lib/tests.nix
index afbaf11a7f7b..d33e3a824e34 100644
--- a/lib/tests.nix
+++ b/lib/tests.nix
@@ -135,8 +135,8 @@ runTests {
   # these tests assume attributes are converted to lists
   # in alphabetical order
 
-  testMkKeyValueLine = {
-    expr = generators.mkKeyValueLine ":" "f:oo" "bar";
+  testMkKeyValueDefault = {
+    expr = generators.mkKeyValueDefault ":" "f:oo" "bar";
     expected = ''f\:oo:bar'';
   };
 
