From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/81] apply current-section to current-page too
Date: Tue, 03 Sep 2019 17:42:02 +0000
Message-ID: <68020.patch.83f3cd40b49b@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/83f3cd40b49bfed2cada812f352d35e7d7cf5498
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index 9086646853b6..61bd9aa522c3 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -125,17 +125,34 @@
  
  
  
+ <xsl:template name="toc.contexutalization.classes">
+  <xsl:param name="toc-context" />
+  <xsl:param name="initial" select="''" /> 
+  
+  <xsl:attribute name="class">
+   <xsl:value-of select="$initial" />
+   <xsl:if test=". = $toc-context"> current-page</xsl:if>
+   <xsl:if test="./descendant-or-self::node() = $toc-context"> current-section</xsl:if>
+  </xsl:attribute>
+ </xsl:template>
+ 
  <xsl:template name="toc.line">
   <xsl:param name="toc-context" select="."/>
   <xsl:param name="depth" select="1"/>
   <xsl:param name="depth.from.context" select="8"/>
   
+  <xsl:call-template name="toc.contexutalization.classes">
+   <xsl:with-param name="toc-context" select="$toc-context" />
+  </xsl:call-template>
+  
   <span>
-   <xsl:attribute name="class">
-    <xsl:value-of select="local-name(.)"/>
-    <xsl:if test=". = $toc-context"> current-page</xsl:if>
-    <xsl:if test="./descendant::node() = $toc-context"> current-section</xsl:if>
-   </xsl:attribute>
+   
+   <xsl:call-template name="toc.contexutalization.classes">
+    <xsl:with-param name="toc-context" select="$toc-context" />
+    <xsl:with-param name="initial">
+     <xsl:value-of select="local-name(.)"/>
+    </xsl:with-param>
+   </xsl:call-template>
    
    <!-- * if $autotoc.label.in.hyperlink is zero, then output the label -->
    <!-- * before the hyperlinked title (as the DSSSL stylesheet does) -->
