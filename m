From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/81] params: go back to the standard toc-context
Date: Tue, 03 Sep 2019 17:41:51 +0000
Message-ID: <68020.patch.002896766e7f@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/002896766e7fc07b3f53b27f64a74be200f97846
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index 9128ea0a4aee..b52d69f2f5a2 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -14,14 +14,12 @@
  <xsl:param name="admon.style" select="''" />
  <xsl:param name="callout.graphics.extension" select="'.svg'" />
 <!-- <xsl:param name="qanda.in.toc" select="1" />-->
- <xsl:template name="make.toc">
+<xsl:template name="make.toc">
   <xsl:param name="toc-context" select="."/>
   <xsl:param name="toc.title.p" select="true()"/>
   <xsl:param name="nodes" select="/NOT-AN-ELEMENT"/>
   <xsl:variable name="root-nodes" select="/"/>
   
-  <xsl:variable name="root-toc-context" select="/"/>
-  
   <xsl:variable name="nodes.plus" select="$root-nodes | d:qandaset"/>
   
   <xsl:variable name="toc.title">
@@ -59,7 +57,7 @@
       <xsl:copy-of select="$toc.title"/>
       <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
        <xsl:call-template name="toc.list.attributes">
-        <xsl:with-param name="toc-context" select="$root-toc-context"/>
+        <xsl:with-param name="toc-context" select="$toc-context"/>
         <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
         <xsl:with-param name="nodes" select="$root-nodes"/>
        </xsl:call-template>
@@ -78,12 +76,12 @@
         <xsl:copy-of select="$toc.title"/>
         <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
          <xsl:call-template name="toc.list.attributes">
-          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+          <xsl:with-param name="toc-context" select="$toc-context"/>
           <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
           <xsl:with-param name="nodes" select="$root-nodes"/>
          </xsl:call-template>
          <xsl:apply-templates select="$nodes.plus" mode="toc">
-          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+          <xsl:with-param name="toc-context" select="$toc-context"/>
          </xsl:apply-templates>
         </xsl:element>
        </div>
@@ -95,12 +93,12 @@
         <xsl:copy-of select="$toc.title"/>
         <xsl:element name="{$toc.list.type}" namespace="http://www.w3.org/1999/xhtml">
          <xsl:call-template name="toc.list.attributes">
-          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+          <xsl:with-param name="toc-context" select="$toc-context"/>
           <xsl:with-param name="toc.title.p" select="$toc.title.p"/>
           <xsl:with-param name="nodes" select="$root-nodes"/>
          </xsl:call-template>
          <xsl:apply-templates select="$root-nodes" mode="toc">
-          <xsl:with-param name="toc-context" select="$root-toc-context"/>
+          <xsl:with-param name="toc-context" select="$toc-context"/>
          </xsl:apply-templates>
         </xsl:element>
        </div>
