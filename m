From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/81] nix-doc-tools: add timing information to each xsltproc step
Date: Tue, 03 Sep 2019 17:43:02 +0000
Message-ID: <68020.patch.b7b3efeb91ac@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/b7b3efeb91acc081b027094c4e16962605b0c057
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 0cfde816785b..cec3616e6688 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -124,14 +124,16 @@ let
       exit 1
     fi
 
-    xmllint --nonet \
+    echo "combining..."
+    time xmllint --nonet \
       --xinclude \
       --noxincludenode "$input" \
       --output "${combined-file-name}"
 
+    echo "building man pages..."
     # Build the man pages
     mkdir -p $output/share/man
-    xsltproc --nonet \
+    time xsltproc --nonet \
       --maxdepth 6000 \
       --param man.output.in.separate.dir 1 \
       --param man.output.base.dir "'$output/share/man/'" \
@@ -141,10 +143,11 @@ let
       ${combined-file-name}
 
     # Build the HTML docs
+    echo "building HTML docs..."
     mkdir -p "$output/share/doc/${name}/html"
     cp -r ./generated/web/* "$output/share/doc/${name}/html"
     chmod -R u+w "$output/share/doc/${name}/html"
-    xsltproc \
+    time xsltproc \
       --nonet --xinclude \
       --output "$output/share/doc/${name}/html/" \
       ./generated/chunk-xhtml.xsl \
@@ -153,7 +156,8 @@ let
     (
     combined="$PWD/${combined-file-name}"
     cd $output/share/doc/${name}/html/
-    docbook-index \
+    echo "    ...indexing"
+    time docbook-index \
       --anchors \
       "$combined" \
       ./ \
@@ -161,8 +165,9 @@ let
     )
 
     # Build the EPUB docs
+    echo "building epub..."
     mkdir -p "$scratch/epub/OEBPS"
-    xsltproc --nonet \
+    time xsltproc --nonet \
       --output "$scratch/epub/" \
       ./generated/epub.xsl \
       ${combined-file-name}
