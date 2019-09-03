From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/81] Toc: add 'current-page' class to the currently active element
Date: Tue, 03 Sep 2019 17:41:59 +0000
Message-ID: <68020.patch.95081e09195e@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/95081e09195ef3991c300fbc934068ea8c93931a
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 50 ++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index fdd280c5186e..c174078b4668 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -117,4 +117,54 @@
   </xsl:choose>
  </xsl:template>
  
+ 
+ 
+ <xsl:template name="toc.line">
+  <xsl:param name="toc-context" select="."/>
+  <xsl:param name="depth" select="1"/>
+  <xsl:param name="depth.from.context" select="8"/>
+  
+  <span>
+   <xsl:attribute name="class">
+    <xsl:value-of select="local-name(.)"/>
+    <xsl:if test=". = $toc-context"> current-page</xsl:if>
+   </xsl:attribute>
+   
+   <!-- * if $autotoc.label.in.hyperlink is zero, then output the label -->
+   <!-- * before the hyperlinked title (as the DSSSL stylesheet does) -->
+   <xsl:if test="$autotoc.label.in.hyperlink = 0">
+    <xsl:variable name="label">
+     <xsl:apply-templates select="." mode="label.markup"/>
+    </xsl:variable>
+    <xsl:copy-of select="$label"/>
+    <xsl:if test="$label != ''">
+     <xsl:value-of select="$autotoc.label.separator"/>
+    </xsl:if>
+   </xsl:if>
+   
+   <a>
+    <xsl:attribute name="href">
+     <xsl:call-template name="href.target">
+      <xsl:with-param name="context" select="$toc-context"/>
+      <xsl:with-param name="toc-context" select="$toc-context"/>
+     </xsl:call-template>
+    </xsl:attribute>
+    
+    <!-- * if $autotoc.label.in.hyperlink is non-zero, then output the label -->
+    <!-- * as part of the hyperlinked title -->
+    <xsl:if test="not($autotoc.label.in.hyperlink = 0)">
+     <xsl:variable name="label">
+      <xsl:apply-templates select="." mode="label.markup"/>
+     </xsl:variable>
+     <xsl:copy-of select="$label"/>
+     <xsl:if test="$label != ''">
+      <xsl:value-of select="$autotoc.label.separator"/>
+     </xsl:if>
+    </xsl:if>
+    
+    <xsl:apply-templates select="." mode="titleabbrev.markup"/>
+   </a>
+  </span>
+ </xsl:template>
+ 
 </xsl:stylesheet>
