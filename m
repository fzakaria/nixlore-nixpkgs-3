From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/81] nixpkgs docs: use nix-doc-tools
Date: Tue, 03 Sep 2019 17:42:32 +0000
Message-ID: <68020.patch.bfffe741a3dd@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/bfffe741a3dd9bfc19d08899a13a656ce7400795
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile    | 54 ++++++++++++++++++++++++-------------------------
 doc/default.nix | 12 +++++++----
 2 files changed, 35 insertions(+), 31 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index 2b76cdd7ff1b..914e87ab4dea 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -8,10 +8,10 @@ debug:
 	nix-shell --run "xmloscopy --docbook5 ./manual.xml ./manual-full.xml"
 
 .PHONY: format
-format: doc-support/result
+format: doc-support
 	find . -iname '*.xml' -type f | while read f; do \
 		echo $$f ;\
-		xmlformat --config-file "doc-support/result/xmlformat.conf" -i $$f ;\
+		xmlformat --config-file "doc-support/xmlformat.conf" -i $$f ;\
 	done
 
 .PHONY: fix-misc-xml
@@ -21,19 +21,19 @@ fix-misc-xml:
 
 .PHONY: clean
 clean:
-	rm -f ${MD_TARGETS} doc-support/result .version manual-full.xml functions/library/locations.xml functions/library/generated
+	rm -f ${MD_TARGETS} doc-support .version manual-full.xml functions/library/locations.xml functions/library/generated
 	rm -rf ./out/ ./highlightjs
 
 .PHONY: validate
-validate: manual-full.xml doc-support/result
-	jing doc-support/result/docbook.rng manual-full.xml
+validate: manual-full.xml doc-support
+	jing doc-support/docbook.rng manual-full.xml
 
-out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
+out/html/index.html: doc-support manual-full.xml style.css highlightjs
 	mkdir -p out/html
 	xsltproc \
 		--nonet --xinclude \
 		--output $@ \
-		doc-support/result/chunk-xhtml.xsl \
+		doc-support/chunk-xhtml.xsl \
 		./manual-full.xml
 
 	# Assert that every generated HTML file has a ToC
@@ -41,8 +41,8 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
 		grep -q 'class="toc"' "$$f"; \
 	done
 
-	cp doc-support/result/elasticlunr/elasticlunr.min.js out/html/
-	cp doc-support/result/search.js out/html/
+	cp doc-support/elasticlunr/elasticlunr.min.js out/html/
+	cp doc-support/search.js out/html/
 	docbook-index \
 		./manual-full.xml \
 		./out/html/ \
@@ -55,50 +55,50 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs
 	cp ./style.css out/html/style.css
 
 	mkdir -p out/html/images/callouts
-	cp doc-support/result/xsl/docbook/images/callouts/*.svg out/html/images/callouts/
+	cp doc-support/xsl/docbook/images/callouts/*.svg out/html/images/callouts/
 	chmod u+w -R out/html/
 
 out/epub/manual.epub: manual-full.xml
 	mkdir -p out/epub/scratch
 	xsltproc --nonet \
 		--output out/epub/scratch/ \
-		doc-support/result/epub.xsl \
+		doc-support/epub.xsl \
 		./manual-full.xml
 
 	cp ./overrides.css out/epub/scratch/OEBPS
 	cp ./style.css out/epub/scratch/OEBPS
 	mkdir -p out/epub/scratch/OEBPS/images/callouts/
-	cp doc-support/result/xsl/docbook/images/callouts/*.svg out/epub/scratch/OEBPS/images/callouts/
+	cp doc-support/xsl/docbook/images/callouts/*.svg out/epub/scratch/OEBPS/images/callouts/
 	echo "application/epub+zip" > mimetype
 	zip -0Xq "out/epub/manual.epub" mimetype
 	rm mimetype
 	cd "out/epub/scratch/" && zip -Xr9D "../manual.epub" *
 	rm -rf "out/epub/scratch/"
 
-highlightjs: doc-support/result
+highlightjs: doc-support
 	mkdir -p highlightjs
-	cp -r doc-support/result/highlightjs/highlight.pack.js highlightjs/
-	cp -r doc-support/result/highlightjs/LICENSE highlightjs/
-	cp -r doc-support/result/highlightjs/mono-blue.css highlightjs/
-	cp -r doc-support/result/highlightjs/loader.js highlightjs/
+	cp -r doc-support/highlightjs/highlight.pack.js highlightjs/
+	cp -r doc-support/highlightjs/LICENSE highlightjs/
+	cp -r doc-support/highlightjs/mono-blue.css highlightjs/
+	cp -r doc-support/highlightjs/loader.js highlightjs/
 
-style.css: doc-support/result
-	cp doc-support/result/style.css style.css
+style.css: doc-support
+	cp doc-support/style.css style.css
 
 manual-full.xml: ${MD_TARGETS} .version functions/library/locations.xml functions/library/generated *.xml **/*.xml **/**/*.xml
 	xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
 
-.version: doc-support/result
-	ln -fs ./doc-support/result/version .version
+.version: doc-support
+	ln -fs ./doc-support/version .version
 
-doc-support/result: doc-support/default.nix
-	(cd doc-support; nix-build)
+doc-support: default.nix
+	nix-build -A doc-support --out-link ./doc-support
 
-functions/library/locations.xml: doc-support/result
-	ln -fs $(realpath ./doc-support/result/function-locations.xml) functions/library/locations.xml
+functions/library/locations.xml: doc-support
+	ln -fs $(realpath ./doc-support/function-locations.xml) functions/library/locations.xml
 
-functions/library/generated: doc-support/result
-	ln -fs $(realpath ./doc-support/result/function-docs) functions/library/generated
+functions/library/generated: doc-support
+	ln -fs $(realpath ./doc-support/function-docs) functions/library/generated
 
 %.section.xml: %.section.md
 	pandoc $^ -w docbook+smart \
diff --git a/doc/default.nix b/doc/default.nix
index 669e0ab1b590..3041a9058d7f 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,8 +1,8 @@
 { pkgs ? (import ./.. { }), nixpkgs ? { }}:
 let
 
-  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
-  functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
+  locationsXml = import ./doc-customisation/lib-function-locations.nix { inherit pkgs nixpkgs; };
+  functionDocs = import ./doc-customisation/lib-function-docs.nix { inherit locationsXml pkgs; };
 
   lib = pkgs.lib;
   doc-support = pkgs.nix-doc-tools {
@@ -23,8 +23,8 @@ in pkgs.stdenv.mkDerivation {
   postPatch = ''
     # Ensures we don't have the developer's files in the input.
     rm -rf ./out
-    rm -f ./doc-support/result
-    ln -s ${doc-support} ./doc-support/result
+    rm -f ./doc-support
+    ln -s ${doc-support} ./doc-support
   '';
 
   installPhase = ''
@@ -37,4 +37,8 @@ in pkgs.stdenv.mkDerivation {
     echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products
     echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
   '';
+
+  passthru = {
+    inherit doc-support;
+  };
 }
