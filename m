From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Moved string templating to nix
Date: Sat, 04 Mar 2017 22:38:34 +0000
Message-ID: <23505.patch.a801c0bd1a79@nixpkgs.nixlore.dev>
In-Reply-To: <23505@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505/commits/a801c0bd1a796a21c0399d823f8a6bfb9d63009e
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix    |  7 ++---
 doc/fn-docs.nix    | 46 +++++++++++++++++++++++++++++++-
 doc/lib2docbook.rb | 65 ----------------------------------------------
 3 files changed, 47 insertions(+), 71 deletions(-)
 delete mode 100644 doc/lib2docbook.rb

diff --git a/doc/default.nix b/doc/default.nix
index 987039770f0e..e968e8ae8074 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -3,10 +3,7 @@ let
   lib = pkgs.lib;
   sources = lib.sourceFilesBySuffices ./. [".xml"];
   sources-langs = ./languages-frameworks;
-  libDocJSON = builtins.toFile "options.json" (builtins.toJSON (import ./fn-docs.nix));
-  libDocBook= pkgs.runCommand "options-db.xml" {} ''
-    ${pkgs.ruby}/bin/ruby ${./lib2docbook.rb} < ${libDocJSON} > $out
-  '';
+  libChapter = builtins.toFile "lib.xml" (import ./fn-docs.nix).docChapter;
 in
 pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
@@ -77,7 +74,7 @@ pkgs.stdenv.mkDerivation {
       outputFile = "./languages-frameworks/vim.xml";
     }
   + ''
-    cp ${libDocBook} ./lib.xml
+    cp ${libChapter} ./lib.xml
 
     echo ${lib.nixpkgsVersion} > .version
 
diff --git a/doc/fn-docs.nix b/doc/fn-docs.nix
index 7dafd5e58b0d..2bd8aca3fa8d 100644
--- a/doc/fn-docs.nix
+++ b/doc/fn-docs.nix
@@ -29,8 +29,52 @@ let
       set_val = lib.${set};
       documentedFunctions = filterDocumentedFunctions set_val;
     in map (n: {name = ["lib" set n]; docs = mkDocs set_val.${n};  }) documentedFunctions;
+
+  makeDocChapter = topLevel: categorized:
+    let
+      prefix = ''
+        <chapter xmlns="http://docbook.org/ns/docbook"
+                 xmlns:xlink="http://www.w3.org/1999/xlink"
+                 xml:id="chap-lib-functions">
+
+        <title>Library functions</title>
+        <para>This paragraph describes the available library functions.</para>
+      '';
+      postfix = "</chapter>";
+      toplevel.prefix = ''
+        <section xml:id="sec-lib-functions-top-level">
+        <title>Top level functions</title>
+        <para>These functions are available under <varname>pkgs.lib</varname></para>
+      '';
+      toplevel.postfix = "</section>";
+      categories.prefix = ''
+        <section xml:id="sec-lib-functions-all">
+        <title>All library functions</title>
+        <para>These functions are available under <varname>pkgs.$category.$name</varname></para>
+      '';
+      categories.postfix = "</section>";
+      makeDocExample = example:
+            "<para><emphasis>Example:</emphasis><programlisting>${example}</programlisting></para>";
+      makeDocFn = { docs, name }: ''
+        <varlistentry>
+          <term><option>${concatStringsSep "." name}</option></term>
+          <listitem>
+          <para>${docs.description}</para>
+          ${
+            lib.concatStrings (map makeDocExample docs.examples)
+          }
+          </listitem>
+        </varlistentry>
+      '';
+      makeDocFns = fns: "<variablelist>" + (lib.concatStrings (map makeDocFn fns)) + "</variablelist>";
+    in
+    prefix +
+    toplevel.prefix + (makeDocFns topLevel) + toplevel.postfix +
+    categories.prefix + (makeDocFns categorized) + categories.postfix +
+    postfix;
 in
-{
+rec {
   categorized = concatLists (map find_functions sets);
   topLevel = topLevelDocumentedFunctions;
+  docChapter = makeDocChapter topLevel categorized;
 }
diff --git a/doc/lib2docbook.rb b/doc/lib2docbook.rb
deleted file mode 100644
index 9ca99770280c..000000000000
--- a/doc/lib2docbook.rb
+++ /dev/null
@@ -1,65 +0,0 @@
-require "json"
-documented_functions = JSON.load(STDIN.read)
-
-
-puts <<EOF
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="chap-lib-functions">
-
-<title>Library functions</title>
-<para>This paragraph describes the available library functions.</para>
-EOF
-
-puts <<EOF
-<section xml:id="sec-lib-functions-top-level">
-<title>Top level functions</title>
-<para>These functions are available under <varname>pkgs.lib</varname></para>
-<variablelist>
-EOF
-
-documented_functions["topLevel"].each do |function|
-  puts <<-EOF
-    <varlistentry>
-      <term><option>#{function["name"].join(".")}</option></term>
-      <listitem>
-      <para>
-        #{function["docs"]["description"]}
-      </para>
-      #{function["docs"]["examples"].map do |example|
-        "<para><emphasis>Example:</emphasis><programlisting>#{example}</programlisting></para>"
-        end.join("\n")
-      }
-      </listitem>
-    </varlistentry>
-  EOF
-end
-
-puts "</variablelist></section>"
-
-puts <<EOF
-<section xml:id="sec-lib-functions-all">
-<title>All library functions</title>
-<para>These functions are available under <varname>pkgs.$category.$name</varname></para>
-<variablelist>
-EOF
-
-documented_functions["categorized"].each do |function|
-  puts <<-EOF
-    <varlistentry>
-      <term><option>#{function["name"].join(".")}</option></term>
-      <listitem>
-      <para>
-        #{function["docs"]["description"]}
-      </para>
-      #{function["docs"]["examples"].map do |example|
-        "<para><emphasis>Example:</emphasis><programlisting>#{example}</programlisting></para>"
-        end.join("\n")
-      }
-      </listitem>
-    </varlistentry>
-  EOF
-end
-
-puts "</variablelist></section>"
-puts "</chapter>"
