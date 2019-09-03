From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/81] Make each chunk get a toc
Date: Tue, 03 Sep 2019 17:41:58 +0000
Message-ID: <68020.patch.6c8dcdeee816@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/6c8dcdeee816cc97e0fe51043f07228e2139984f
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index b52d69f2f5a2..fdd280c5186e 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -13,6 +13,13 @@
  <xsl:param name="toc.section.depth" select="99" />
  <xsl:param name="admon.style" select="''" />
  <xsl:param name="callout.graphics.extension" select="'.svg'" />
+ <!--
+  Interacts with chunking to make sure each chunk (ie: .html output file)
+  gets a ToC.
+  http://www.sagehill.net/docbookxsl/TOCcontrol.html#SectionTocs
+ -->
+ <xsl:param name="generate.section.toc.level" select="1" />
+ 
 <!-- <xsl:param name="qanda.in.toc" select="1" />-->
 <xsl:template name="make.toc">
   <xsl:param name="toc-context" select="."/>
