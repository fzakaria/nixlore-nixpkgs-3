From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/81] docs: switch to toc.xml for a page-per-toc-enttry
Date: Tue, 03 Sep 2019 17:41:52 +0000
Message-ID: <68020.patch.4de2dbad98f4@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/4de2dbad98f4d1f56d180b92217b328a2f56f1fe
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                   | 9 ++++++++-
 doc/doc-support/default.nix    | 2 +-
 doc/doc-support/parameters.xsl | 1 +
 3 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index df88e5c6c4c8..2200acae2937 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -28,7 +28,7 @@ clean:
 validate: manual-full.xml doc-support/result
 	jing doc-support/result/docbook.rng manual-full.xml
 
-out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
+out/html/index.html: doc-support/result manual-full.xml style.css highlightjs toc.xml
 	mkdir -p out/html
 	xsltproc \
 		--nonet --xinclude \
@@ -78,6 +78,13 @@ highlightjs: doc-support/result
 manual-full.xml: ${MD_TARGETS} .version functions/library/locations.xml functions/library/generated *.xml **/*.xml **/**/*.xml
 	xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
 
+toc.xml:
+	xsltproc -o toc.xml \
+	  --stringparam chunk.section.depth 8 \
+	  --stringparam chunk.first.sections 1 \
+	  doc-support/result/xsl/docbook/html/maketoc.xsl \
+	  manual-full.xml
+
 .version: doc-support/result
 	ln -rfs ./doc-support/result/version .version
 
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index f4271cec9625..6c80cff3eb4f 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -19,7 +19,7 @@ let
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${builtins.toString ./../../docbook-xsl-1.79.2/xhtml/chunk.xsl}" />
+      <xsl:import href="${builtins.toString ./../../docbook-xsl-1.79.2/xhtml/chunktoc.xsl}" />
       <xsl:import href="${builtins.toString ./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index b52d69f2f5a2..54f144eba11c 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -13,6 +13,7 @@
  <xsl:param name="toc.section.depth" select="99" />
  <xsl:param name="admon.style" select="''" />
  <xsl:param name="callout.graphics.extension" select="'.svg'" />
+ <xsl:param name="chunk.toc" select="'toc.xml'" />
 <!-- <xsl:param name="qanda.in.toc" select="1" />-->
 <xsl:template name="make.toc">
   <xsl:param name="toc-context" select="."/>
