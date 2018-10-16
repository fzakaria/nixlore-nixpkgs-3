From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixpkgs docs: Extract XSL parameters in to a common XSL file
Date: Tue, 16 Oct 2018 01:55:27 +0000
Message-ID: <48497.patch.c4dd3f5816c1@nixpkgs.nixlore.dev>
In-Reply-To: <48497@nixpkgs.nixlore.dev>
References: <48497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48497/commits/c4dd3f5816c1ace9d25a3070b15307c96b046183
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a single configuration file reduces the need to think about
how quoting works from Nix -> Bash -> Make -> xsltproc -> XSL

Additionally, it allows us to make additional interesting
customisations as needed.
---
 doc/Makefile                         | 16 ++++++++++------
 doc/_build/.gitignore                |  1 +
 doc/_build/build-epub.xsl            |  9 +++++++++
 doc/_build/build-html.xsl            |  9 +++++++++
 doc/_build/customisations-common.xsl | 25 +++++++++++++++++++++++++
 doc/default.nix                      | 10 ----------
 6 files changed, 54 insertions(+), 16 deletions(-)
 create mode 100644 doc/_build/.gitignore
 create mode 100644 doc/_build/build-epub.xsl
 create mode 100644 doc/_build/build-html.xsl
 create mode 100644 doc/_build/customisations-common.xsl

diff --git a/doc/Makefile b/doc/Makefile
index c6aed62a9396..f9accc27c62e 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -21,17 +21,21 @@ fix-misc-xml:
 clean:
 	rm -f ${MD_TARGETS} .version manual-full.xml functions/library/locations.xml
 	rm -rf ./out/ ./highlightjs
+	rm _build/xsl
 
 .PHONY: validate
 validate: manual-full.xml
 	jing "$$RNG" manual-full.xml
 
-out/html/index.html: manual-full.xml style.css highlightjs
+_build/xsl:
+	ln -s "$$XSL" "_build/xsl"
+
+out/html/index.html: _build/xsl manual-full.xml style.css highlightjs
 	mkdir -p out/html
-	xsltproc ${xsltFlags} \
+	xsltproc \
 		--nonet --xinclude \
 		--output $@ \
-		"$$XSL/docbook/xhtml/docbook.xsl" \
+		./_build/build-html.xsl \
 		./manual-full.xml
 
 	mkdir -p out/html/highlightjs/
@@ -44,11 +48,11 @@ out/html/index.html: manual-full.xml style.css highlightjs
 	cp "$$XSL/docbook/images/callouts/"*.svg out/html/images/callouts/
 	chmod u+w -R out/html/
 
-out/epub/manual.epub: manual-full.xml
+out/epub/manual.epub: _build/xsl manual-full.xml
 	mkdir -p out/epub/scratch
-	xsltproc ${xsltFlags} --nonet \
+	xsltproc --nonet \
 		--output out/epub/scratch/ \
-		"$$XSL/docbook/epub/docbook.xsl" \
+		./_build/build-epub.xsl \
 		./manual-full.xml
 
 	cp ./overrides.css out/epub/scratch/OEBPS
diff --git a/doc/_build/.gitignore b/doc/_build/.gitignore
new file mode 100644
index 000000000000..72ca5e7a01b3
--- /dev/null
+++ b/doc/_build/.gitignore
@@ -0,0 +1 @@
+xsl
diff --git a/doc/_build/build-epub.xsl b/doc/_build/build-epub.xsl
new file mode 100644
index 000000000000..8811a2f004da
--- /dev/null
+++ b/doc/_build/build-epub.xsl
@@ -0,0 +1,9 @@
+<?xml version='1.0'?>
+<xsl:stylesheet
+    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+    xmlns:docbook="http://docbook.org/ns/docbook"
+    version="1.0">
+
+  <xsl:import href="./xsl/docbook/epub/docbook.xsl"/>
+  <xsl:import href="./customisations-common.xsl" />
+</xsl:stylesheet>
diff --git a/doc/_build/build-html.xsl b/doc/_build/build-html.xsl
new file mode 100644
index 000000000000..ae81eeedc6d1
--- /dev/null
+++ b/doc/_build/build-html.xsl
@@ -0,0 +1,9 @@
+<?xml version='1.0'?>
+<xsl:stylesheet
+    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+    xmlns:docbook="http://docbook.org/ns/docbook"
+    version="1.0">
+
+  <xsl:import href="./xsl/docbook/xhtml/docbook.xsl"/>
+  <xsl:import href="./customisations-common.xsl" />
+</xsl:stylesheet>
diff --git a/doc/_build/customisations-common.xsl b/doc/_build/customisations-common.xsl
new file mode 100644
index 000000000000..34a2574d9f02
--- /dev/null
+++ b/doc/_build/customisations-common.xsl
@@ -0,0 +1,25 @@
+<?xml version='1.0'?>
+<!--
+See:
+
+ - parameters: http://docbook.sourceforge.net/release/xsl/current/doc/html/
+ - http://www.sagehill.net/docbookxsl/ParametersInFile.html
+ - http://www.sagehill.net/docbookxsl/CustomMethods.html#CustomizationLayer
+
+Note: If you're passing a string parameter ("stringparam"), you need
+what feels like extra quotes.
+-->
+<xsl:stylesheet
+    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+    version="1.0">
+
+  <xsl:param name="admon.graphics" select="1"/>
+  <xsl:param name="section.autolabel" select="1"/>
+  <xsl:param name="section.label.includes.component.label" select="1"/>
+  <xsl:param name="xref.with.number.and.title" select="1" />
+  <xsl:param name="toc.section.depth" select="3" />
+  <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'"/>
+  <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js'"/>
+  <xsl:param name="admon.style" select="''" />
+  <xsl:param name="callout.graphics.extension" select="'.svg'" />
+</xsl:stylesheet>
diff --git a/doc/default.nix b/doc/default.nix
index 98b4b92be524..3d8baeeefbe4 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -18,16 +18,6 @@ pkgs.stdenv.mkDerivation {
   XSL = "${pkgs.docbook_xsl_ns}/xml/xsl";
   RNG = "${pkgs.docbook5}/xml/rng/docbook/docbook.rng";
   XMLFORMAT_CONFIG = ../nixos/doc/xmlformat.conf;
-  xsltFlags = lib.concatStringsSep " " [
-    "--param section.autolabel 1"
-    "--param section.label.includes.component.label 1"
-    "--stringparam html.stylesheet 'style.css overrides.css highlightjs/mono-blue.css'"
-    "--stringparam html.script './highlightjs/highlight.pack.js ./highlightjs/loader.js'"
-    "--param xref.with.number.and.title 1"
-    "--param toc.section.depth 3"
-    "--stringparam admon.style ''"
-    "--stringparam callout.graphics.extension .svg"
-  ];
 
   postPatch = ''
     rm -rf ./functions/library/locations.xml
