From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/81] Generate search index each build
Date: Tue, 03 Sep 2019 17:41:53 +0000
Message-ID: <68020.patch.76dcc0b992d2@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/76dcc0b992d22247b0778dc4ce3ecc3eacba0c89
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/Makefile            | 5 ++++-
 doc/multiple-output.xml | 6 ++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/doc/Makefile b/doc/Makefile
index 2200acae2937..76885ba34fe3 100644
--- a/doc/Makefile
+++ b/doc/Makefile
@@ -38,7 +38,10 @@ out/html/index.html: doc-support/result manual-full.xml style.css highlightjs to
 
 	cp doc-support/result/elasticlunr/elasticlunr.min.js out/html/
 	cp doc-support/result/search.js out/html/
-	cp doc-support/result/index.json out/html/
+	/home/grahamc/projects/github.com/grahamc/docbook-index/target/debug/docbook-index \
+		./manual-full.xml \
+		./out/html/ \
+		./out/html/index.json
 
 	mkdir -p out/html/highlightjs/
 	cp -r highlightjs out/html/
diff --git a/doc/multiple-output.xml b/doc/multiple-output.xml
index 83275bb2fbd1..45b8e2034170 100644
--- a/doc/multiple-output.xml
+++ b/doc/multiple-output.xml
@@ -1,7 +1,5 @@
 <?xml version="1.0" encoding="UTF-8"?>
-<!DOCTYPE chapter [
-  <!ENTITY ndash "&#x2013;"> <!-- @vcunat likes to use this one ;-) -->
-]>
+<!DOCTYPE chapter >
 <chapter xmlns="http://docbook.org/ns/docbook"
          xmlns:xlink="http://www.w3.org/1999/xlink"
          xml:id="chap-multiple-output">
@@ -114,7 +112,7 @@
    <title>File type groups</title>
 
    <para>
-    The support code currently recognizes some particular kinds of outputs and either instructs the build system of the package to put files into their desired outputs or it moves the files during the fixup phase. Each group of file types has an <varname>outputFoo</varname> variable specifying the output name where they should go. If that variable isn't defined by the derivation writer, it is guessed &ndash; a default output name is defined, falling back to other possibilities if the output isn't defined.
+    The support code currently recognizes some particular kinds of outputs and either instructs the build system of the package to put files into their desired outputs or it moves the files during the fixup phase. Each group of file types has an <varname>outputFoo</varname> variable specifying the output name where they should go. If that variable isn't defined by the derivation writer, it is guessed &#x2013; a default output name is defined, falling back to other possibilities if the output isn't defined.
    </para>
 
    <variablelist>
