From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/81] doc-support: make more generic by passing the locationsXml and functionDocs in to a buildEnv separately
Date: Tue, 03 Sep 2019 17:42:27 +0000
Message-ID: <68020.patch.8b11cc381f9d@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/8b11cc381f9d27afdb84494fa3a43fc5ed21e2cc
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                               |  6 +--
 doc/doc-support/default.nix                | 56 +++++++++++-----------
 doc/doc-support/lib-function-docs.nix      |  5 +-
 doc/doc-support/lib-function-locations.nix | 10 ++--
 4 files changed, 41 insertions(+), 36 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index bd4a7e55b9f6..2b76cdd7ff1b 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -89,16 +89,16 @@ manual-full.xml: ${MD_TARGETS} .version functions/library/locations.xml function
 	xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
 
 .version: doc-support/result
-	ln -rfs ./doc-support/result/version .version
+	ln -fs ./doc-support/result/version .version
 
 doc-support/result: doc-support/default.nix
 	(cd doc-support; nix-build)
 
 functions/library/locations.xml: doc-support/result
-	ln -rfs ./doc-support/result/function-locations.xml functions/library/locations.xml
+	ln -fs $(realpath ./doc-support/result/function-locations.xml) functions/library/locations.xml
 
 functions/library/generated: doc-support/result
-	ln -rfs ./doc-support/result/function-docs functions/library/generated
+	ln -fs $(realpath ./doc-support/result/function-docs) functions/library/generated
 
 %.section.xml: %.section.md
 	pandoc $^ -w docbook+smart \
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 967da2c664e9..991d7fefc830 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -43,7 +43,7 @@ let
   };
 
   styles = pkgs.stdenvNoCC.mkDerivation {
-    name = "nixpkgs-doc-styles";
+    name = "doc-styles";
     src = ./styles;
 
     buildInputs = with pkgs.nodePackages; [
@@ -71,29 +71,31 @@ let
 
     dontInstall = true;
   };
-in pkgs.runCommand "doc-support" {}
-''
-  mkdir result
-  (
-    cd result
-    ln -s ${locationsXml} ./function-locations.xml
-    ln -s ${functionDocs} ./function-docs
-
-    ln -s ${pkgs.docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
-    ln -s ${pkgs.docbook_xsl_ns}/xml/xsl ./xsl
-    ln -s ${epub-xsl} ./epub.xsl
-    ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
-    ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
-
-    ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
-    ln -s ${pkgs.documentation-highlighter} ./highlightjs
-
-    ln -s ${./search.js} ./search.js
-    ln -s ${elasticlunr} ./elasticlunr
-
-    echo -n "${version}" > ./version
-
-    ln -s ${styles} ./style.css
-  )
-  mv result $out
-''
+
+  standard-tools = pkgs.runCommand "standard-doc-support" {}
+  ''
+    mkdir result
+    (
+      cd result
+      ln -s ${pkgs.docbook5}/xml/rng/docbook/docbook.rng ./docbook.rng
+      ln -s ${pkgs.docbook_xsl_ns}/xml/xsl ./xsl
+      ln -s ${epub-xsl} ./epub.xsl
+      ln -s ${chunk-xhtml-xsl} ./chunk-xhtml.xsl
+      ln -s ${onepage-xhtml-xsl} ./onepage-xhtml.xsl
+
+      ln -s ${../../nixos/doc/xmlformat.conf} ./xmlformat.conf
+      ln -s ${pkgs.documentation-highlighter} ./highlightjs
+
+      ln -s ${./search.js} ./search.js
+      ln -s ${elasticlunr} ./elasticlunr
+
+      echo -n "${version}" > ./version
+
+      ln -s ${styles} ./style.css
+    )
+    mv result $out
+  '';
+in pkgs.buildEnv {
+  name = "docs-tooling";
+  paths = [ standard-tools locationsXml functionDocs ];
+}
diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index 5199b949e7b8..fc9a36c259cb 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -10,12 +10,13 @@ with pkgs; stdenv.mkDerivation {
 
   buildInputs = [ nixdoc ];
   installPhase = ''
+    mkdir -p $out/function-docs
     function docgen {
-      nixdoc -c "$1" -d "$2" -f "../lib/$1.nix"  > "$out/$1.xml"
+      nixdoc -c "$1" -d "$2" -f "../lib/$1.nix"  > "$out/function-docs/$1.xml"
     }
 
     mkdir -p $out
-    ln -s ${locationsXml} $out/locations.xml
+    ln -s ${locationsXml}/function-locations.xml $out/function-docs/locations.xml
 
     docgen strings 'String manipulation functions'
     docgen trivial 'Miscellaneous functions'
diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
index 68edd2709854..c8db6c080eb9 100644
--- a/doc/doc-support/lib-function-locations.nix
+++ b/doc/doc-support/lib-function-locations.nix
@@ -72,9 +72,10 @@ let
       '')
       relativeLocs);
 
-in pkgs.writeText
-    "locations.xml"
-    ''
+in pkgs.writeTextFile {
+  name = "function-locations.xml";
+  destination = "/function-locations.xml";
+  text = ''
     <section xmlns="http://docbook.org/ns/docbook"
          xmlns:xlink="http://www.w3.org/1999/xlink"
          version="5">
@@ -82,4 +83,5 @@ in pkgs.writeText
          <para>This file is only for inclusion by other files.</para>
          ${xmlstrings}
     </section>
-    ''
+  '';
+}
