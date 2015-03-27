From: "Nikita Mikhailov" <nslqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] doc: separate manual and option list
Date: Fri, 27 Mar 2015 18:03:31 +0000
Message-ID: <7034.patch.8788c771d021@nixpkgs.nixlore.dev>
In-Reply-To: <7034@nixpkgs.nixlore.dev>
References: <7034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7034/commits/8788c771d021e9ed644c6ada7a1b461a9d284a0c
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix                  |  4 ++--
 nixos/doc/manual/html-customization-layer.xsl | 21 ++++++++++++++++++-
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 33f11517bb98..e8128c5af08f 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -120,8 +120,8 @@ in rec {
         --param chunk.section.depth 0 \
         --param chunk.first.sections 1 \
         --param use.id.as.filename 1 \
-        --stringparam generate.toc "book toc chapter toc appendix toc" \
-        --nonet --xinclude --output $dst/index.html \
+        --stringparam generate.toc "book toc chapter appendix toc" \
+        --nonet --xinclude --output $dst/ \
         ${./html-customization-layer.xsl} ./manual.xml
 
       mkdir -p $dst/images/callouts
diff --git a/nixos/doc/manual/html-customization-layer.xsl b/nixos/doc/manual/html-customization-layer.xsl
index 8a1f141fe376..fc508b6a76a6 100644
--- a/nixos/doc/manual/html-customization-layer.xsl
+++ b/nixos/doc/manual/html-customization-layer.xsl
@@ -5,7 +5,26 @@
     xmlns:d="http://docbook.org/ns/docbook"
     version="1.0">
 
-  <xsl:import href="http://docbook.sourceforge.net/release/xsl-ns/current/xhtml/docbook.xsl"/>
+  <xsl:import href="http://docbook.sourceforge.net/release/xsl-ns/current/xhtml/chunk.xsl"/>
+
+  <!-- Chunking  -->
+  <xsl:param name="onechunk" select="1"/>
+  <xsl:param name="suppress.navigation">1</xsl:param>
+
+  <xsl:template match="d:appendix">
+    <xsl:call-template name="process-chunk"/>
+  </xsl:template>
+
+  <xsl:template name="chunk">
+    <xsl:param name="node" select="."/>
+    <!-- returns 1 if $node is a chunk -->
+    <xsl:choose>
+      <xsl:when test="$node/parent::*/processing-instruction('dbhtml')[normalize-space(.) = 'stop-chunking']">0</xsl:when>
+      <xsl:when test="not($node/parent::*)">1</xsl:when>
+      <xsl:when test="local-name($node)='appendix'">1</xsl:when>
+      <xsl:otherwise>0</xsl:otherwise>
+    </xsl:choose>
+  </xsl:template>
 
   <!-- Allow to manually set language in snippet -->
   <xsl:template match="d:programlisting" mode="class.value">
