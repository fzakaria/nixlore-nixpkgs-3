From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] doc: Update XML paths
Date: Mon, 16 Oct 2017 00:43:40 +0000
Message-ID: <30457.patch.630cac404e5a@nixpkgs.nixlore.dev>
In-Reply-To: <30457@nixpkgs.nixlore.dev>
References: <30457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30457/commits/630cac404e5a1afe3818f5b1abce17d5dcd220e9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index cfd51fba257e..531aae722edc 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -81,26 +81,26 @@ pkgs.stdenv.mkDerivation {
 
     # validate against relaxng schema
     xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
-    ${pkgs.jing}/bin/jing ${pkgs.docbook5}/xml/rng/docbook/docbook.rng manual-full.xml
+    ${pkgs.jing}/bin/jing ${pkgs.docbook5}/share/xml/docbook-5.0/rng/docbook.rng manual-full.xml
 
     dst=$out/share/doc/nixpkgs
     mkdir -p $dst
     xsltproc $xsltFlags --nonet --xinclude \
       --output $dst/manual.html \
-      ${pkgs.docbook5_xsl}/xml/xsl/docbook/xhtml/docbook.xsl \
+      ${pkgs.docbook5_xsl}/share/xml/docbook-xsl-ns/xhtml/docbook.xsl \
       ./manual.xml
 
     cp ${./style.css} $dst/style.css
 
     mkdir -p $dst/images/callouts
-    cp "${pkgs.docbook5_xsl}/xml/xsl/docbook/images/callouts/"*.gif $dst/images/callouts/
+    cp "${pkgs.docbook5_xsl}/share/xml/docbook-xsl-ns/images/callouts/"*.gif $dst/images/callouts/
 
     mkdir -p $out/nix-support
     echo "doc manual $dst manual.html" >> $out/nix-support/hydra-build-products
 
     xsltproc $xsltFlags --nonet --xinclude \
       --output $dst/epub/ \
-      ${pkgs.docbook5_xsl}/xml/xsl/docbook/epub/docbook.xsl \
+      ${pkgs.docbook5_xsl}/share/xml/docbook-xsl-ns/epub/docbook.xsl \
       ./manual.xml
 
     cp -r $dst/images $dst/epub/OEBPS
