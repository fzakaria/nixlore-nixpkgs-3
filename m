From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/81] Build the nixpkgs docs with the new builder, pt2
Date: Tue, 03 Sep 2019 17:42:37 +0000
Message-ID: <68020.patch.fadde0d1e911@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/fadde0d1e911e1a664bdd44fdb10d083e02a2cf8
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                              | 53 +----------------------
 doc/default.nix                           |  5 ++-
 pkgs/tools/misc/nix-doc-tools/default.nix |  1 +
 pkgs/tools/misc/nix-doc-tools/lib.nix     |  2 +
 4 files changed, 8 insertions(+), 53 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index 914e87ab4dea..2c2f8af35f2d 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -1,7 +1,7 @@
 MD_TARGETS=$(addsuffix .xml, $(basename $(wildcard ./*.md ./**/*.md)))
 
 .PHONY: all
-all: validate format out/html/index.html out/epub/manual.epub
+all: ${MD_TARGETS}
 
 .PHONY: debug
 debug:
@@ -41,65 +41,14 @@ out/html/index.html: doc-support manual-full.xml style.css highlightjs
 		grep -q 'class="toc"' "$$f"; \
 	done
 
-	cp doc-support/elasticlunr/elasticlunr.min.js out/html/
-	cp doc-support/search.js out/html/
 	docbook-index \
 		./manual-full.xml \
 		./out/html/ \
 		./out/html/index.js
 
-	mkdir -p out/html/highlightjs/
-	cp -r highlightjs out/html/
-
-	cp ./overrides.css out/html/
-	cp ./style.css out/html/style.css
-
-	mkdir -p out/html/images/callouts
-	cp doc-support/xsl/docbook/images/callouts/*.svg out/html/images/callouts/
-	chmod u+w -R out/html/
-
-out/epub/manual.epub: manual-full.xml
-	mkdir -p out/epub/scratch
-	xsltproc --nonet \
-		--output out/epub/scratch/ \
-		doc-support/epub.xsl \
-		./manual-full.xml
-
-	cp ./overrides.css out/epub/scratch/OEBPS
-	cp ./style.css out/epub/scratch/OEBPS
-	mkdir -p out/epub/scratch/OEBPS/images/callouts/
-	cp doc-support/xsl/docbook/images/callouts/*.svg out/epub/scratch/OEBPS/images/callouts/
-	echo "application/epub+zip" > mimetype
-	zip -0Xq "out/epub/manual.epub" mimetype
-	rm mimetype
-	cd "out/epub/scratch/" && zip -Xr9D "../manual.epub" *
-	rm -rf "out/epub/scratch/"
-
-highlightjs: doc-support
-	mkdir -p highlightjs
-	cp -r doc-support/highlightjs/highlight.pack.js highlightjs/
-	cp -r doc-support/highlightjs/LICENSE highlightjs/
-	cp -r doc-support/highlightjs/mono-blue.css highlightjs/
-	cp -r doc-support/highlightjs/loader.js highlightjs/
-
-style.css: doc-support
-	cp doc-support/style.css style.css
-
-manual-full.xml: ${MD_TARGETS} .version functions/library/locations.xml functions/library/generated *.xml **/*.xml **/**/*.xml
-	xmllint --nonet --xinclude --noxincludenode manual.xml --output manual-full.xml
-
-.version: doc-support
-	ln -fs ./doc-support/version .version
-
 doc-support: default.nix
 	nix-build -A doc-support --out-link ./doc-support
 
-functions/library/locations.xml: doc-support
-	ln -fs $(realpath ./doc-support/function-locations.xml) functions/library/locations.xml
-
-functions/library/generated: doc-support
-	ln -fs $(realpath ./doc-support/function-docs) functions/library/generated
-
 %.section.xml: %.section.md
 	pandoc $^ -w docbook+smart \
 		-f markdown+smart \
diff --git a/doc/default.nix b/doc/default.nix
index e495f2b80617..adfeec13cb5d 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -15,9 +15,12 @@ in pkgs.nix-doc-tools
     functionDocs
   ];
 
-  nativeBuildInputs = [ pkgs.pandoc ];
+  nativeBuildInputs = with pkgs; [ pandoc findutils gnumake gnused ];
 
   preBuild = ''
     ln -fs $(realpath ./generated/function-locations.xml) ./functions/library/locations.xml
+    ln -fs $(realpath ./generated/function-docs) ./functions/library/generated
+
+    make
   '';
 }
diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 908c31797f73..b61f93b5946d 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -59,6 +59,7 @@ let
       ./generated/epub.xsl \
       ${combined-file-name}
 
+    cp ./generated/web/style.css "$scratch/epub/OEBPS/style.css"
     cp ${doclib.epub-overrides} "$scratch/epub/OEBPS/override.css"
     mkdir -p "$scratch/epub/OEBPS/images/callouts/"
     cp ${docbook_xsl_ns}/xml/xsl/docbook/images/callouts/*.svg "$scratch/epub/OEBPS/images/callouts/"
diff --git a/pkgs/tools/misc/nix-doc-tools/lib.nix b/pkgs/tools/misc/nix-doc-tools/lib.nix
index 55ea7fe17c79..d139c714b410 100644
--- a/pkgs/tools/misc/nix-doc-tools/lib.nix
+++ b/pkgs/tools/misc/nix-doc-tools/lib.nix
@@ -96,6 +96,8 @@ rec {
       cp -r ${elasticlunr}/elasticlunr.min.js ./web/elasticlunr.min.js
       cp ${styles} ./web/style.css
       cp ${epub-overrides} ./web/overrides.css
+      mkdir -p ./web/images/callouts/
+      cp ${docbook_xsl_ns}/xml/xsl/docbook/images/callouts/*.svg ./web/images/callouts/
 
       chmod -R u+w ./web
     )
