From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/81] fixups
Date: Tue, 03 Sep 2019 17:42:13 +0000
Message-ID: <68020.patch.6038d09e8318@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/6038d09e8318c6f2971aa1bba2e1ebfa6389e670
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 38 ++++++++++++++---------------
 doc/manual.xml                 | 44 +++++++++++++++++-----------------
 2 files changed, 41 insertions(+), 41 deletions(-)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index 61bd9aa522c3..ffade67b0070 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -25,16 +25,16 @@
   http://www.sagehill.net/docbookxsl/TOCcontrol.html#SectionTocs
  -->
  <xsl:param name="generate.section.toc.level" select="1" />
- 
+
 <!-- <xsl:param name="qanda.in.toc" select="1" />-->
 <xsl:template name="make.toc">
   <xsl:param name="toc-context" select="."/>
   <xsl:param name="toc.title.p" select="true()"/>
   <xsl:param name="nodes" select="/NOT-AN-ELEMENT"/>
   <xsl:variable name="root-nodes" select="/"/>
-  
+
   <xsl:variable name="nodes.plus" select="$root-nodes | d:qandaset"/>
-  
+
   <xsl:variable name="toc.title">
    <xsl:if test="$toc.title.p">
     <xsl:choose>
@@ -57,7 +57,7 @@
     </xsl:choose>
    </xsl:if>
   </xsl:variable>
-  
+
   <xsl:choose>
    <xsl:when test="$manual.toc != ''">
     <xsl:variable name="id">
@@ -118,42 +118,42 @@
       </xsl:if>
      </xsl:otherwise>
     </xsl:choose>
-    
+
    </xsl:otherwise>
   </xsl:choose>
  </xsl:template>
- 
- 
- 
+
+
+
  <xsl:template name="toc.contexutalization.classes">
   <xsl:param name="toc-context" />
-  <xsl:param name="initial" select="''" /> 
-  
+  <xsl:param name="initial" select="''" />
+
   <xsl:attribute name="class">
    <xsl:value-of select="$initial" />
    <xsl:if test=". = $toc-context"> current-page</xsl:if>
    <xsl:if test="./descendant-or-self::node() = $toc-context"> current-section</xsl:if>
   </xsl:attribute>
  </xsl:template>
- 
+
  <xsl:template name="toc.line">
   <xsl:param name="toc-context" select="."/>
   <xsl:param name="depth" select="1"/>
   <xsl:param name="depth.from.context" select="8"/>
-  
+
   <xsl:call-template name="toc.contexutalization.classes">
    <xsl:with-param name="toc-context" select="$toc-context" />
   </xsl:call-template>
-  
+
   <span>
-   
+
    <xsl:call-template name="toc.contexutalization.classes">
     <xsl:with-param name="toc-context" select="$toc-context" />
     <xsl:with-param name="initial">
      <xsl:value-of select="local-name(.)"/>
     </xsl:with-param>
    </xsl:call-template>
-   
+
    <!-- * if $autotoc.label.in.hyperlink is zero, then output the label -->
    <!-- * before the hyperlinked title (as the DSSSL stylesheet does) -->
    <xsl:if test="$autotoc.label.in.hyperlink = 0">
@@ -165,7 +165,7 @@
      <xsl:value-of select="$autotoc.label.separator"/>
     </xsl:if>
    </xsl:if>
-   
+
    <a>
     <xsl:attribute name="href">
      <xsl:call-template name="href.target">
@@ -173,7 +173,7 @@
       <xsl:with-param name="toc-context" select="$toc-context"/>
      </xsl:call-template>
     </xsl:attribute>
-    
+
     <!-- * if $autotoc.label.in.hyperlink is non-zero, then output the label -->
     <!-- * as part of the hyperlinked title -->
     <xsl:if test="not($autotoc.label.in.hyperlink = 0)">
@@ -185,10 +185,10 @@
       <xsl:value-of select="$autotoc.label.separator"/>
      </xsl:if>
     </xsl:if>
-    
+
     <xsl:apply-templates select="." mode="titleabbrev.markup"/>
    </a>
   </span>
  </xsl:template>
- 
+
 </xsl:stylesheet>
diff --git a/doc/manual.xml b/doc/manual.xml
index 6ae59f3861fe..ab845e1a1086 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -1,25 +1,25 @@
 <book xmlns="http://docbook.org/ns/docbook"
       xmlns:xi="http://www.w3.org/2001/XInclude">
-  <info>
-    <title>Nixpkgs Users and Contributors Guide</title>
-    <subtitle>Version <xi:include href=".version" parse="text" />
-    </subtitle>
-  </info>
-  <xi:include href="introduction.chapter.xml" />
-  <xi:include href="quick-start.xml" />
-  <xi:include href="package-specific-user-notes.xml" />
-  <xi:include href="stdenv.xml" />
-  <xi:include href="multiple-output.xml" />
-  <xi:include href="cross-compilation.xml" />
-  <xi:include href="configuration.xml" />
-  <xi:include href="functions.xml" />
-  <xi:include href="meta.xml" />
-  <xi:include href="languages-frameworks/index.xml" />
-  <xi:include href="platform-notes.xml" />
-  <xi:include href="package-notes.xml" />
-  <xi:include href="overlays.xml" />
-  <xi:include href="coding-conventions.xml" />
-  <xi:include href="submitting-changes.xml" />
-  <xi:include href="reviewing-contributions.xml" />
-  <xi:include href="contributing.xml" />
+ <info>
+  <title>Nixpkgs Users and Contributors Guide</title>
+  <subtitle>Version <xi:include href=".version" parse="text" />
+  </subtitle>
+ </info>
+ <xi:include href="introduction.chapter.xml" />
+ <xi:include href="quick-start.xml" />
+ <xi:include href="package-specific-user-notes.xml" />
+ <xi:include href="stdenv.xml" />
+ <xi:include href="multiple-output.xml" />
+ <xi:include href="cross-compilation.xml" />
+ <xi:include href="configuration.xml" />
+ <xi:include href="functions.xml" />
+ <xi:include href="meta.xml" />
+ <xi:include href="languages-frameworks/index.xml" />
+ <xi:include href="platform-notes.xml" />
+ <xi:include href="package-notes.xml" />
+ <xi:include href="overlays.xml" />
+ <xi:include href="coding-conventions.xml" />
+ <xi:include href="submitting-changes.xml" />
+ <xi:include href="reviewing-contributions.xml" />
+ <xi:include href="contributing.xml" />
 </book>
