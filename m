From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/81] nix-doc-tools: accept tools over the arg instead of { nixpkgs } (wip)
Date: Tue, 03 Sep 2019 17:42:29 +0000
Message-ID: <68020.patch.c371fbd1cc2f@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/c371fbd1cc2f80306880aeb935b3a7f1e25f598a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 38 +++++++++++------------
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 991d7fefc830..782a3809c9d3 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -1,40 +1,40 @@
-{ pkgs ? (import ../.. {}), nixpkgs ? { }}:
+{ lib, writeText, docbook_xsl_ns, fetchFromGitHub, stdenvNoCC
+, nodePackages, runCommand, docbook5, documentation-highlighter
+, buildEnv }:
 let
-  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
-  functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
-  version = pkgs.lib.version;
+  version = lib.version;
 
-  epub-xsl = pkgs.writeText "epub.xsl" ''
+  epub-xsl = writeText "epub.xsl" ''
     <?xml version='1.0'?>
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
+      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
       <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
 
-  chunk-xhtml-xsl = pkgs.writeText "chunk-xhtml.xsl" ''
+  chunk-xhtml-xsl = writeText "chunk-xhtml.xsl" ''
     <?xml version='1.0'?>
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
+      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunkfast.xsl" />
       <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
 
-  onepage-xhtml-xsl = pkgs.writeText "onepage-xhtml.xsl" ''
+  onepage-xhtml-xsl = writeText "onepage-xhtml.xsl" ''
     <?xml version='1.0'?>
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
+      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
       <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
 
-  elasticlunr = pkgs.fetchFromGitHub {
+  elasticlunr = fetchFromGitHub {
     owner = "weixsong";
     repo = "elasticlunr.js";
     # 2019-07-04
@@ -42,11 +42,11 @@ let
     sha256 = "1kn4v96hjs2q4y0fqgj8k1xmbh5291s351r92x9w17j6g9wqj7li";
   };
 
-  styles = pkgs.stdenvNoCC.mkDerivation {
+  styles = stdenvNoCC.mkDerivation {
     name = "doc-styles";
     src = ./styles;
 
-    buildInputs = with pkgs.nodePackages; [
+    buildInputs = with nodePackages; [
       less
       svgo
     ];
@@ -72,19 +72,19 @@ let
     dontInstall = true;
   };
 
-  standard-tools = pkgs.runCommand "standard-doc-support" {}
+  standard-tools = runCommand "standard-doc-support" {}
   ''
     mkdir result
     (
       cd result
-      ln -s ${pkgs.docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
-      ln -s ${pkgs.docbook_xsl_ns}/xml/xsl ./xsl
+      ln -s ${docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
+      ln -s ${docbook_xsl_ns}/xml/xsl ./xsl
       ln -s ${epub-xsl} ./epub.xsl
       ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
       ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
 
       ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
-      ln -s ${pkgs.documentation-highlighter} ./highlightjs
+      ln -s ${documentation-highlighter} ./highlightjs
 
       ln -s ${./search.js} ./search.js
       ln -s ${elasticlunr} ./elasticlunr
@@ -95,7 +95,7 @@ let
     )
     mv result $out
   '';
-in pkgs.buildEnv {
+in buildEnv {
   name = "docs-tooling";
-  paths = [ standard-tools locationsXml functionDocs ];
+  paths = [ standard-tools ];
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8530b596d4a7..d431a3500581 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2663,6 +2663,8 @@ in
 
   docbook-index = callPackage ../tools/misc/docbook-index { };
 
+  nix-doc-tools = = callPackage ../tools/misc/nix-doc-tools { };
+
   docear = callPackage ../applications/office/docear { };
 
   dockbarx = callPackage ../applications/misc/dockbarx { };
