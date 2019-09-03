From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_67/81]_nix-doc-tools:_docbook=5Fxsl=5Fns_=E2=86=92_docbo?= =?utf-8?q?ok-xsl-ns?=
Date: Tue, 03 Sep 2019 17:42:54 +0000
Message-ID: <68020.patch.c4c5176095ba@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/c4c5176095ba6a4f864732c992169bd928c890fc
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix |  4 ++--
 pkgs/tools/misc/nix-doc-tools/lib.nix     | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index aeced9a1246b..500ee1afb60d 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -1,4 +1,4 @@
-{ lib, callPackage, buildEnv, writeShellScriptBin, docbook_xsl_ns, stdenvNoCC }:
+{ lib, callPackage, buildEnv, writeShellScriptBin, docbook-xsl-ns, stdenvNoCC }:
 {
   name
   , src
@@ -154,7 +154,7 @@ let
     cp ./generated/web/style.css "$scratch/epub/OEBPS/style.css"
     cp ${doclib.epub-overrides} "$scratch/epub/OEBPS/override.css"
     mkdir -p "$scratch/epub/OEBPS/images/callouts/"
-    cp ${docbook_xsl_ns}/xml/xsl/docbook/images/callouts/*.svg "$scratch/epub/OEBPS/images/callouts/"
+    cp ${docbook-xsl-ns}/xml/xsl/docbook/images/callouts/*.svg "$scratch/epub/OEBPS/images/callouts/"
 
     echo "application/epub+zip" > "$scratch/mimetype"
     zip -0Xq "$scratch/output.epub" "$scratch/mimetype"
diff --git a/pkgs/tools/misc/nix-doc-tools/lib.nix b/pkgs/tools/misc/nix-doc-tools/lib.nix
index bea6e7968ec8..905cc165f605 100644
--- a/pkgs/tools/misc/nix-doc-tools/lib.nix
+++ b/pkgs/tools/misc/nix-doc-tools/lib.nix
@@ -1,4 +1,4 @@
-{ lib, writeText, docbook_xsl_ns, fetchFromGitHub, stdenvNoCC
+{ lib, writeText, docbook-xsl-ns, fetchFromGitHub, stdenvNoCC
 , nodePackages, runCommand, docbook5, documentation-highlighter
 , libxml2, libxslt, zip, xmlformat, docbook-index, coreutils
 , jing, xmloscopy, findutils }:
@@ -12,7 +12,7 @@ rec {
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
+      <xsl:import href="${docbook-xsl-ns}/xml/xsl/docbook/epub/docbook.xsl" />
       <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
@@ -22,7 +22,7 @@ rec {
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
+      <xsl:import href="${docbook-xsl-ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
       <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
@@ -32,7 +32,7 @@ rec {
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
+      <xsl:import href="${docbook-xsl-ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
       <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
@@ -81,7 +81,7 @@ rec {
     (
       cd result
       ln -s ${docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
-      ln -s ${docbook_xsl_ns}/xml/xsl ./xsl
+      ln -s ${docbook-xsl-ns}/xml/xsl ./xsl
       ln -s ${epub-xsl} ./epub.xsl
       ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
       ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
@@ -98,7 +98,7 @@ rec {
       cp ${styles} ./web/style.css
       cp ${epub-overrides} ./web/overrides.css
       mkdir -p ./web/images/callouts/
-      cp ${docbook_xsl_ns}/xml/xsl/docbook/images/callouts/*.svg ./web/images/callouts/
+      cp ${docbook-xsl-ns}/xml/xsl/docbook/images/callouts/*.svg ./web/images/callouts/
 
       chmod -R u+w ./web
     )
