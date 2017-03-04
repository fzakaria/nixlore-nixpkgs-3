From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add docFn function to lib.
Date: Sat, 04 Mar 2017 22:38:33 +0000
Message-ID: <23505.patch.28df07737f55@nixpkgs.nixlore.dev>
In-Reply-To: <23505@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505/commits/28df07737f5582f10d0b7e66e15b305ae16cb22b
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables generating documentation about the lib.* functions
automatically, and opens doors to a poor mans auto-complete with
the standard library functions.
---
 doc/default.nix    |   7 +++
 doc/fn-docs.nix    |  36 +++++++++++++++
 doc/lib2docbook.rb |  65 +++++++++++++++++++++++++++
 doc/manual.xml     |   1 +
 lib/default.nix    |   5 ++-
 lib/fndoc.nix      |  15 +++++++
 lib/strings.nix    | 108 +++++++++++++++++++++++++--------------------
 7 files changed, 188 insertions(+), 49 deletions(-)
 create mode 100644 doc/fn-docs.nix
 create mode 100644 doc/lib2docbook.rb
 create mode 100644 lib/fndoc.nix

diff --git a/doc/default.nix b/doc/default.nix
index eaf3bb8d7a89..987039770f0e 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -3,6 +3,10 @@ let
   lib = pkgs.lib;
   sources = lib.sourceFilesBySuffices ./. [".xml"];
   sources-langs = ./languages-frameworks;
+  libDocJSON = builtins.toFile "options.json" (builtins.toJSON (import ./fn-docs.nix));
+  libDocBook= pkgs.runCommand "options-db.xml" {} ''
+    ${pkgs.ruby}/bin/ruby ${./lib2docbook.rb} < ${libDocJSON} > $out
+  '';
 in
 pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
@@ -73,6 +77,8 @@ pkgs.stdenv.mkDerivation {
       outputFile = "./languages-frameworks/vim.xml";
     }
   + ''
+    cp ${libDocBook} ./lib.xml
+
     echo ${lib.nixpkgsVersion} > .version
 
     # validate against relaxng schema
@@ -94,6 +100,7 @@ pkgs.stdenv.mkDerivation {
     mkdir -p $out/nix-support
     echo "doc manual $dst manual.html" >> $out/nix-support/hydra-build-products
 
+
     xsltproc $xsltFlags --nonet --xinclude \
       --output $dst/epub/ \
       ${pkgs.docbook5_xsl}/xml/xsl/docbook/epub/docbook.xsl \
diff --git a/doc/fn-docs.nix b/doc/fn-docs.nix
new file mode 100644
index 000000000000..7dafd5e58b0d
--- /dev/null
+++ b/doc/fn-docs.nix
@@ -0,0 +1,36 @@
+# Assume that there is only one level of nesting in lib.
+#
+with builtins;
+let
+  pkgs = import ./.. {};
+  inherit (pkgs) lib;
+  sets = filter (x: (typeOf lib.${x}) == "set") (attrNames lib);
+
+  filterDocumentedFunctions = set:
+    let
+      isSet = n: (typeOf set.${n}) == "set";
+      hasType = n: set.${n} ? type;
+      predicate = x: isSet x && hasType x && lib.${x}.type=="documentedFunction";
+    in filter predicate (attrNames set);
+
+  mkDocs = fn: let
+    examples = if fn.example != null
+      then (assert fn.examples == []; [ fn.example ])
+      else fn.examples;
+  in { inherit (fn) description; inherit examples; };
+
+  topLevelDocumentedFunctions =
+    let
+      documentedFunctions = filterDocumentedFunctions lib;
+    in map (n: {name = ["lib" n]; docs = mkDocs lib.${n};  }) documentedFunctions;
+
+  find_functions = set:
+    let
+      set_val = lib.${set};
+      documentedFunctions = filterDocumentedFunctions set_val;
+    in map (n: {name = ["lib" set n]; docs = mkDocs set_val.${n};  }) documentedFunctions;
+in
+{
+  categorized = concatLists (map find_functions sets);
+  topLevel = topLevelDocumentedFunctions;
+}
diff --git a/doc/lib2docbook.rb b/doc/lib2docbook.rb
new file mode 100644
index 000000000000..9ca99770280c
--- /dev/null
+++ b/doc/lib2docbook.rb
@@ -0,0 +1,65 @@
+require "json"
+documented_functions = JSON.load(STDIN.read)
+
+
+puts <<EOF
+<chapter xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xml:id="chap-lib-functions">
+
+<title>Library functions</title>
+<para>This paragraph describes the available library functions.</para>
+EOF
+
+puts <<EOF
+<section xml:id="sec-lib-functions-top-level">
+<title>Top level functions</title>
+<para>These functions are available under <varname>pkgs.lib</varname></para>
+<variablelist>
+EOF
+
+documented_functions["topLevel"].each do |function|
+  puts <<-EOF
+    <varlistentry>
+      <term><option>#{function["name"].join(".")}</option></term>
+      <listitem>
+      <para>
+        #{function["docs"]["description"]}
+      </para>
+      #{function["docs"]["examples"].map do |example|
+        "<para><emphasis>Example:</emphasis><programlisting>#{example}</programlisting></para>"
+        end.join("\n")
+      }
+      </listitem>
+    </varlistentry>
+  EOF
+end
+
+puts "</variablelist></section>"
+
+puts <<EOF
+<section xml:id="sec-lib-functions-all">
+<title>All library functions</title>
+<para>These functions are available under <varname>pkgs.$category.$name</varname></para>
+<variablelist>
+EOF
+
+documented_functions["categorized"].each do |function|
+  puts <<-EOF
+    <varlistentry>
+      <term><option>#{function["name"].join(".")}</option></term>
+      <listitem>
+      <para>
+        #{function["docs"]["description"]}
+      </para>
+      #{function["docs"]["examples"].map do |example|
+        "<para><emphasis>Example:</emphasis><programlisting>#{example}</programlisting></para>"
+        end.join("\n")
+      }
+      </listitem>
+    </varlistentry>
+  EOF
+end
+
+puts "</variablelist></section>"
+puts "</chapter>"
diff --git a/doc/manual.xml b/doc/manual.xml
index 75bd21557fd1..b54258b8792e 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -16,6 +16,7 @@
   <xi:include href="cross-compilation.xml" />
   <xi:include href="configuration.xml" />
   <xi:include href="functions.xml" />
+  <xi:include href="lib.xml" />
   <xi:include href="meta.xml" />
   <xi:include href="languages-frameworks/index.xml" />
   <xi:include href="package-notes.xml" />
diff --git a/lib/default.nix b/lib/default.nix
index c0d7899b882a..2512cad9d4e8 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -1,5 +1,8 @@
 let
 
+  # document functions
+  fndoc = import ./fndoc.nix;
+
   # trivial, often used functions
   trivial = import ./trivial.nix;
 
@@ -35,7 +38,7 @@ let
   fetchers = import ./fetchers.nix;
 
 in
-  { inherit trivial
+  { inherit fndoc trivial
             attrsets lists strings stringsWithDeps
             customisation maintainers meta sources
             modules options types
diff --git a/lib/fndoc.nix b/lib/fndoc.nix
new file mode 100644
index 000000000000..d94d6b3d7f84
--- /dev/null
+++ b/lib/fndoc.nix
@@ -0,0 +1,15 @@
+{
+  docFn = {
+    description,
+    fn,
+    examples ? [],
+    example ? null
+  }:
+  let documentedFunction =
+    {
+      type = "documentedFunction";
+      __functor = self: x: fn x;
+      inherit description example examples;
+    };
+  in documentedFunction;
+}
diff --git a/lib/strings.nix b/lib/strings.nix
index 86af4d438344..e473095ea536 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -3,6 +3,7 @@
 let lib = import ./default.nix;
 
 inherit (builtins) length;
+inherit (lib.fndoc) docFn;
 
 in
 
@@ -10,58 +11,69 @@ rec {
 
   inherit (builtins) stringLength substring head tail isString replaceStrings;
 
-  /* Concatenate a list of strings.
-
-     Example:
-       concatStrings ["foo" "bar"]
-       => "foobar"
-  */
-  concatStrings = builtins.concatStringsSep "";
-
-  /* Map a function over a list and concatenate the resulting strings.
-
-     Example:
-       concatMapStrings (x: "a" + x) ["foo" "bar"]
-       => "afooabar"
-  */
-  concatMapStrings = f: list: concatStrings (map f list);
-
-  /* Like `concatMapStrings' except that the f functions also gets the
-     position as a parameter.
-
-     Example:
-       concatImapStrings (pos: x: "${toString pos}-${x}") ["foo" "bar"]
-       => "1-foo2-bar"
-  */
-  concatImapStrings = f: list: concatStrings (lib.imap f list);
-
-  /* Place an element between each element of a list
-
-     Example:
-       intersperse "/" ["usr" "local" "bin"]
-       => ["usr" "/" "local" "/" "bin"].
-  */
-  intersperse = separator: list:
-    if list == [] || length list == 1
-    then list
-    else tail (lib.concatMap (x: [separator x]) list);
-
-  /* Concatenate a list of strings with a separator between each element
-
-     Example:
+  concatStrings = docFn {
+    description = "Concatenate a list of strings";
+    example = ''
+      concastStrings ["foo "bar"]
+      => "foobar"
+    '';
+
+    fn = builtins.concatStringsSep "";
+  };
+
+  concatMapStrings = docFn {
+    description = "Map a function over a list and concatenate the resulting strings.";
+    example = ''
+      concatMapStrings (x: "a" + x) ["foo" "bar"]
+      => "afooabar"
+    '';
+
+    fn = f: list: concatStrings (map f list);
+  };
+
+  concatImapStrings = docFn {
+    description = "Like `concatMapStrings' except that the f functions also gets the position as a parameter.";
+    example = ''
+      concatImapStrings (pos: x: "''${toString pos}-''${x}") ["foo" "bar"]
+      => "1-foo2-bar"
+    '';
+
+    fn = f: list: concatStrings (lib.imap f list);
+  };
+
+  intersperse = docFn {
+    description = "Place an element between each element of a list.";
+    example = ''
+      intersperse "/" ["usr" "local" "bin"]
+      => ["usr" "/" "local" "/" "bin"].
+    '';
+
+    fn = separator: list:
+      if list == [] || length list == 1
+      then list
+      else tail (lib.concatMap (x: [separator x]) list);
+  };
+
+  concatStringsSep = docFn {
+    description = "Concatenate a list of strings with a separator between each element";
+    example = ''
         concatStringsSep "/" ["usr" "local" "bin"]
         => "usr/local/bin"
-  */
-  concatStringsSep = builtins.concatStringsSep or (separator: list:
-    concatStrings (intersperse separator list));
+    '';
 
-  /* First maps over the list and then concatenates it.
+    fn = builtins.concatStringsSep or (separator: list:
+      concatStrings (intersperse separator list));
+  };
 
-     Example:
-        concatMapStringsSep "-" (x: toUpper x)  ["foo" "bar" "baz"]
-        => "FOO-BAR-BAZ"
-  */
-  concatMapStringsSep = sep: f: list: concatStringsSep sep (map f list);
+  concatMapStringsSep = docFn {
+    description = "First maps over the list and then concatenates it.";
+    example = ''
+      concatMapStringsSep "-" (x: toUpper x)  ["foo" "bar" "baz"]
+      => "FOO-BAR-BAZ"
+    '';
+
+    fn = sep: f: list: concatStringsSep sep (map f list);
+  };
 
   /* First imaps over the list and then concatenates it.
 
