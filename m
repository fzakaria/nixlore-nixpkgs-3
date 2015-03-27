From: "Nikita Mikhailov" <nslqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] doc: switch to single-page manual
Date: Fri, 27 Mar 2015 18:03:29 +0000
Message-ID: <7034.patch.2191ccdd0e13@nixpkgs.nixlore.dev>
In-Reply-To: <7034@nixpkgs.nixlore.dev>
References: <7034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7034/commits/2191ccdd0e1314779cec1ca886f6b0808df3ed5d
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix                  | 2 +-
 nixos/doc/manual/html-customization-layer.xsl | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index a7a3c103dcb8..0cd53e9fb833 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -116,7 +116,7 @@ in rec {
         --param chunk.first.sections 1 \
         --param use.id.as.filename 1 \
         --stringparam generate.toc "book toc chapter toc appendix toc" \
-        --nonet --xinclude --output $dst/ \
+        --nonet --xinclude --output $dst/index.html \
         ${./html-customization-layer.xsl} ./manual.xml
 
       mkdir -p $dst/images/callouts
diff --git a/nixos/doc/manual/html-customization-layer.xsl b/nixos/doc/manual/html-customization-layer.xsl
index 5da96b2a89c2..8537709525a4 100644
--- a/nixos/doc/manual/html-customization-layer.xsl
+++ b/nixos/doc/manual/html-customization-layer.xsl
@@ -5,7 +5,7 @@
     xmlns:d="http://docbook.org/ns/docbook"
     version="1.0">
 
-  <xsl:import href="http://docbook.sourceforge.net/release/xsl-ns/current/xhtml/chunkfast.xsl"/>
+  <xsl:import href="http://docbook.sourceforge.net/release/xsl-ns/current/xhtml/docbook.xsl"/>
 
   <!-- Allow to manually set language in snippet -->
   <xsl:template match="d:programlisting" mode="class.value">
