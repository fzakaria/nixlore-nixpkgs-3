From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/81] I think the parameters now chunk with full tocs?
Date: Tue, 03 Sep 2019 17:41:49 +0000
Message-ID: <68020.patch.d7cfda082f0a@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/d7cfda082f0a4605d3b93b638616731b6dff6da9
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                   |   2 +-
 doc/doc-support/default.nix    |  21 ++++--
 doc/doc-support/parameters.xml |  14 ----
 doc/doc-support/parameters.xsl | 114 +++++++++++++++++++++++++++++++++
 4 files changed, 131 insertions(+), 20 deletions(-)
 delete mode 100644 doc/doc-support/parameters.xml
 create mode 100644 doc/doc-support/parameters.xsl

diff --git a/doc/Makefile b/doc/Makefile
index 25b135fd9807..df88e5c6c4c8 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -33,7 +33,7 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
 	xsltproc \
 		--nonet --xinclude \
 		--output $@ \
-		doc-support/result/xhtml.xsl \
+		doc-support/result/chunk-xhtml.xsl \
 		./manual-full.xml
 
 	cp doc-support/result/elasticlunr/elasticlunr.min.js out/html/
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index ab05a86f0c6d..f4271cec9625 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -10,17 +10,27 @@ let
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
       <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />
-      <xsl:import href="${./parameters.xml}"/>
+      <xsl:import href="${./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
 
-  xhtml-xsl = pkgs.writeText "xhtml.xsl" ''
+  chunk-xhtml-xsl = pkgs.writeText "chunk-xhtml.xsl" ''
     <?xml version='1.0'?>
     <xsl:stylesheet
       xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
       version="1.0">
-      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunk.xsl" />
-      <xsl:import href="${./parameters.xml}"/>
+      <xsl:import href="${builtins.toString ./../../docbook-xsl-1.79.2/xhtml/chunk.xsl}" />
+      <xsl:import href="${builtins.toString ./parameters.xsl}"/>
+    </xsl:stylesheet>
+  '';
+
+  onepage-xhtml-xsl = pkgs.writeText "onepage-xhtml.xsl" ''
+    <?xml version='1.0'?>
+    <xsl:stylesheet
+      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+      version="1.0">
+      <xsl:import href="${pkgs.docbook_xsl_ns}/xml/xsl/docbook/xhtml/docbook.xsl" />
+      <xsl:import href="${builtins.toString ./parameters.xsl}"/>
     </xsl:stylesheet>
   '';
 
@@ -44,7 +54,8 @@ in pkgs.runCommand "doc-support" {}
     ln -s ${pkgs.docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
     ln -s ${pkgs.docbook_xsl_ns}/xml/xsl ./xsl
     ln -s ${epub-xsl} ./epub.xsl
-    ln -s ${xhtml-xsl} ./xhtml.xsl
+    ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
+    ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
 
     ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
     ln -s ${pkgs.documentation-highlighter} ./highlightjs
diff --git a/doc/doc-support/parameters.xml b/doc/doc-support/parameters.xml
deleted file mode 100644
index 957fea3df488..000000000000
--- a/doc/doc-support/parameters.xml
+++ /dev/null
@@ -1,14 +0,0 @@
-<?xml version='1.0'?>
-<xsl:stylesheet
-    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
-    version="1.0">
- <xsl:param name="section.autolabel" select="1" />
- <xsl:param name="section.label.includes.component.label" select="1" />
- <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
- <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js'" />
- <xsl:param name="xref.with.number.and.title" select="1" />
- <xsl:param name="use.id.as.filename" select="1" />
- <xsl:param name="toc.section.depth" select="3" />
- <xsl:param name="admon.style" select="''" />
- <xsl:param name="callout.graphics.extension" select="'.svg'" />
-</xsl:stylesheet>
diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
new file mode 100644
index 000000000000..9834e58fa2d5
--- /dev/null
+++ b/doc/doc-support/parameters.xsl
@@ -0,0 +1,114 @@
+<?xml version='1.0'?>
+<xsl:stylesheet
+ xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+ xmlns:d="http://docbook.org/ns/docbook"
+ version="1.0">
+ <xsl:param name="section.autolabel" select="1" />
+ <xsl:param name="section.label.includes.component.label" select="1" />
+ <xsl:param name="html.stylesheet" select="'style.css overrides.css highlightjs/mono-blue.css'" />
+ <xsl:param name="html.script" select="'./highlightjs/highlight.pack.js ./highlightjs/loader.js ./search.js ./elasticlunr.min.js'" />
+ <xsl:param name="xref.with.number.and.title" select="1" />
+ <xsl:param name="use.id.as.filename" select="1" />
+ <xsl:param name="toc.section.depth" select="99" />
+ <xsl:param name="admon.style" select="''" />
+ <xsl:param name="callout.graphics.extension" select="'.svg'" />
+<!-- <xsl:param name="qanda.in.toc" select="1" />-->
+ <xsl:template name="make.toc">
+  <xsl:param name="toc-context" select="."/>
+  <xsl:param name="toc.title.p" select="true()"/>
+  <xsl:param name="nodes" select="/NOT-AN-ELEMENT"/>
+  <xsl:variable name="root-nodes" select="/"/>
+  
+  <xsl:variable name="root-toc-context" select="/"/>
+  
+  <xsl:variable name="nodes.plus" select="$root-nodes | d:qandaset"/>
+  
+  <xsl:variable name="toc.title">
+   <xsl:if test="$toc.title.p">
+    <xsl:choose>
+     <xsl:when test="$make.clean.html != 0">
+      <div class="toc-title">
+       <xsl:call-template name="gentext">
+        <xsl:with-param name="key">TableofContents</xsl:with-param>
+       </xsl:call-template>
+      </div>
+     </xsl:when>
+     <xsl:otherwise>
+      <p>
+       <strong>
+        <xsl:call-template name="gentext">
+         <xsl:with-param name="key">TableofContents</xsl:with-param>
+        </xsl:call-template>
+       </strong>
+      </p>
+     </xsl:otherwise>
+    </xsl:choose>
+   </xsl:if>
+  </xsl:variable>
+  
+  <xsl:choose>
+   <xsl:when test="$manual.toc != ''">
+    <xsl:variable name="id">
+     <xsl:call-template name="object.id"/>
+    </xsl:variable>
+    <xsl:variable name="toc" select="document($manual.toc, .)"/>
+    <xsl:variable name="tocentry" select="$toc//d:tocentry[@linkend=$id]"/>
+    <xsl:if test="$tocentry and $tocentry/*">
+     <div class="toc">
+      <xsl:copy-of select="$toc.title"/>
+      <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
+       <xsl:call-template name="toc.list.attributes">
+        <xsl:with-param name="toc-context" select="$root-toc-context"/>
+        <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
+        <xsl:with-param name="nodes" select="$root-nodes"/>
+       </xsl:call-template>
+       <xsl:call-template name="manual-toc">
+        <xsl:with-param name="tocentry" select="$tocentry/*[1]"/>
+       </xsl:call-template>
+      </xsl:element>
+     </div>
+    </xsl:if>
+   </xsl:when>
+   <xsl:otherwise>
+    <xsl:choose>
+     <xsl:when test="$qanda.in.toc != 0">
+      <xsl:if test="$nodes.plus">
+       <div class="toc">
+        <xsl:copy-of select="$toc.title"/>
+        <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
+         <xsl:call-template name="toc.list.attributes">
+          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+          <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
+          <xsl:with-param name="nodes" select="$root-nodes"/>
+         </xsl:call-template>
+         <xsl:apply-templates select="$nodes.plus" mode="toc">
+          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+         </xsl:apply-templates>
+        </xsl:element>
+       </div>
+      </xsl:if>
+     </xsl:when>
+     <xsl:otherwise>
+      <xsl:if test="$root-nodes">
+       <div class="toc">
+        <xsl:copy-of select="$toc.title"/>
+        <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
+         <xsl:call-template name="toc.list.attributes">
+          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+          <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
+          <xsl:with-param name="nodes" select="$root-nodes"/>
+         </xsl:call-template>
+         <xsl:apply-templates select="$root-nodes" mode="toc">
+          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+         </xsl:apply-templates>
+        </xsl:element>
+       </div>
+      </xsl:if>
+     </xsl:otherwise>
+    </xsl:choose>
+    
+   </xsl:otherwise>
+  </xsl:choose>
+ </xsl:template>
+ 
+</xsl:stylesheet>
