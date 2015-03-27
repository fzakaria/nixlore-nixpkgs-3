From: "Nikita Mikhailov" <nslqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] doc: use highlight.js for syntax highlightning
Date: Fri, 27 Mar 2015 18:03:25 +0000
Message-ID: <7034.patch.79d6d43e8923@nixpkgs.nixlore.dev>
In-Reply-To: <7034@nixpkgs.nixlore.dev>
References: <7034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7034/commits/79d6d43e8923b5d376f1eae5c1a7185c5d0fff08
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix                 |  8 +++++--
 nixos/doc/manual/highlight/init.js           |  7 +++++++
 nixos/doc/manual/programlist-format-html.xsl | 22 ++++++++++++++++++++
 nixos/doc/manual/style.css                   |  3 ---
 4 files changed, 35 insertions(+), 5 deletions(-)
 create mode 100644 nixos/doc/manual/highlight/init.js
 create mode 100644 nixos/doc/manual/programlist-format-html.xsl

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index fdfeb5ca07c1..92c27692ced4 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -102,10 +102,13 @@ in rec {
       # Generate the HTML manual.
       dst=$out/share/doc/nixos
       mkdir -p $dst
+
+      XML_CATALOG_FILES="catalog.xml  file://${docbook5_xsl}/share/xml/docbook-xsl-ns/catalog.xml" \
       xsltproc \
         --param section.autolabel 1 \
         --param section.label.includes.component.label 1 \
-        --stringparam html.stylesheet style.css \
+        --stringparam html.stylesheet "style.css \
+                                       highlight/github.css" \
         --param xref.with.number.and.title 1 \
         --param toc.section.depth 3 \
         --stringparam admon.style "" \
@@ -115,12 +118,13 @@ in rec {
         --param use.id.as.filename 1 \
         --stringparam generate.toc "book toc chapter toc appendix toc" \
         --nonet --xinclude --output $dst/ \
-        ${docbook5_xsl}/xml/xsl/docbook/xhtml/chunkfast.xsl ./manual.xml
+        ${./programlist-format-html.xsl} ./manual.xml
 
       mkdir -p $dst/images/callouts
       cp ${docbook5_xsl}/xml/xsl/docbook/images/callouts/*.gif $dst/images/callouts/
 
       cp ${./style.css} $dst/style.css
+      cp -r ${./highlight} $dst/highlight
 
       mkdir -p $out/nix-support
       echo "nix-build out $out" >> $out/nix-support/hydra-build-products
diff --git a/nixos/doc/manual/highlight/init.js b/nixos/doc/manual/highlight/init.js
new file mode 100644
index 000000000000..5d89855288df
--- /dev/null
+++ b/nixos/doc/manual/highlight/init.js
@@ -0,0 +1,7 @@
+document.onreadystatechange = function () {
+  var listings = document.querySelectorAll('.programlisting, .screen');
+
+  for (i = 0; i < listings.length; ++i) {
+    hljs.highlightBlock(listings[i]);
+  }
+}
diff --git a/nixos/doc/manual/programlist-format-html.xsl b/nixos/doc/manual/programlist-format-html.xsl
new file mode 100644
index 000000000000..74458d5e0df6
--- /dev/null
+++ b/nixos/doc/manual/programlist-format-html.xsl
@@ -0,0 +1,22 @@
+<?xml version="1.0"?>
+
+<xsl:stylesheet
+    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
+    xmlns:d="http://docbook.org/ns/docbook"
+    version="1.0">
+
+  <xsl:import href="http://docbook.sourceforge.net/release/xsl-ns/current/xhtml/chunkfast.xsl"/>
+
+  <!-- Allow to manually set language in snippet -->
+  <xsl:template match="d:programlisting" mode="class.value">
+    <xsl:value-of select="concat('programlisting ', @role)"/>
+  </xsl:template>
+
+  <xsl:template match="d:screen" mode="class.value">
+    <xsl:value-of select="concat('screen ', @role)"/>
+  </xsl:template>
+
+  <!-- Add highlight and init scripts -->
+  <xsl:param name="html.script" select="'highlight/highlight.pack.js highlight/init.js'"/>
+
+</xsl:stylesheet>
diff --git a/nixos/doc/manual/style.css b/nixos/doc/manual/style.css
index 3118b37ead1f..ba9a8d129b9e 100644
--- a/nixos/doc/manual/style.css
+++ b/nixos/doc/manual/style.css
@@ -104,9 +104,6 @@ pre.screen, pre.programlisting
     padding: 3px 3px;
     margin-left: 1.5em;
     margin-right: 1.5em;
-    color: #600000;
-    background: #f4f4f8;
-    font-family: monospace;
     border-radius: 0.4em;
     box-shadow: 0.4em 0.4em 0.5em #e0e0e0;
 }
