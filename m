From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/81] create a docs-generate to do all the dynamic generation steps
Date: Tue, 03 Sep 2019 17:42:38 +0000
Message-ID: <68020.patch.d642a54f7dcb@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/d642a54f7dcb768e08902f9b3a51e5d2d87e2ce5
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile                              | 17 ------------
 pkgs/tools/misc/nix-doc-tools/default.nix | 33 ++++++++++++++++++-----
 2 files changed, 27 insertions(+), 23 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index 2c2f8af35f2d..dad2a03cea53 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -28,23 +28,6 @@ clean:
 validate: manual-full.xml doc-support
 	jing doc-support/docbook.rng manual-full.xml
 
-out/html/index.html: doc-support manual-full.xml style.css highlightjs
-	mkdir -p out/html
-	xsltproc \
-		--nonet --xinclude \
-		--output $@ \
-		doc-support/chunk-xhtml.xsl \
-		./manual-full.xml
-
-	# Assert that every generated HTML file has a ToC
-	for f in $$(find ./out/html -name '*.html'); do \
-		grep -q 'class="toc"' "$$f"; \
-	done
-
-	docbook-index \
-		./manual-full.xml \
-		./out/html/ \
-		./out/html/index.js
 
 doc-support: default.nix
 	nix-build -A doc-support --out-link ./doc-support
diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index b61f93b5946d..5e1ae3f779dd 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -16,7 +16,7 @@ let
     paths = [ doclib.standard-tools ] ++ generated-files;
   };
 
-  tools.build = writeShellScriptBin "docs-build" ''
+  tools.generate = writeShellScriptBin "docs-generate" ''
     PATH=${lib.makeBinPath (doclib.toolbox.build ++ nativeBuildInputs)}
 
     set -eux
@@ -27,15 +27,31 @@ let
     }
     trap finish EXIT
 
-    input="${root-file-name}"
-    output="$1"
-
     rm -f ./generated
     ln -s ${generated} ./generated
 
     (
       ${preBuild}
     )
+  '';
+
+  tools.build = writeShellScriptBin "docs-build" ''
+    PATH=${lib.makeBinPath (doclib.toolbox.build ++ nativeBuildInputs)}
+
+    set -eux
+
+    scratch=$(mktemp -d -t tmp.XXXXXXXXXX)
+    function finish {
+      rm -rf "$scratch"
+    }
+    trap finish EXIT
+
+    input="${root-file-name}"
+    output="$1"
+
+    if [ ! -d ./generated ]; then
+      echo "Please run «docs-generate»"
+    fi
 
     xmllint --nonet \
       --xinclude \
@@ -52,6 +68,11 @@ let
       ./generated/chunk-xhtml.xsl \
       ${combined-file-name}
 
+    docbook-index \
+      ./${combined-file-name} \
+      $output/share/doc/${name}/html/ \
+      $output/share/doc/${name}/html/index.js
+
     # Build the EPUB docs
     mkdir -p "$scratch/epub/OEBPS"
     xsltproc --nonet \
@@ -80,10 +101,10 @@ let
 in stdenvNoCC.mkDerivation {
   inherit name src;
 
-  buildInputs = [ tools.build ];
+  buildInputs = [ tools.generate tools.build ];
 
   buildPhase = ''
-    ls -la
+    docs-generate
     docs-build $out
   '';
 
