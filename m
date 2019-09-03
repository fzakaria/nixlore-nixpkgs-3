From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/81] If the current node in the DOM contains the context in which the TOC is being written, mark it as the current section
Date: Tue, 03 Sep 2019 17:42:00 +0000
Message-ID: <68020.patch.d18643d0f344@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/d18643d0f3447ff05da98cf4c2102211302f88da
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/parameters.xsl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/doc-support/parameters.xsl b/doc/doc-support/parameters.xsl
index c174078b4668..43c56e8331a6 100644
--- a/doc/doc-support/parameters.xsl
+++ b/doc/doc-support/parameters.xsl
@@ -128,6 +128,7 @@
    <xsl:attribute name="class">
     <xsl:value-of select="local-name(.)"/>
     <xsl:if test=". = $toc-context"> current-page</xsl:if>
+    <xsl:if test="./descendant::node() = $toc-context"> current-section</xsl:if>
    </xsl:attribute>
    
    <!-- * if $autotoc.label.in.hyperlink is zero, then output the label -->
