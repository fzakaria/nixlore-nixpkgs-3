From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] nixpkgs: poor mans doc blocks
Date: Sat, 15 Jul 2017 03:18:23 +0000
Message-ID: <27394.patch.68bff281eec4@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394/commits/68bff281eec4a0a6dcdf3c672bf43ae162bbb2ad
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix |  30 ++++++++++-
 doc/manual.xml  |   1 +
 lib/lists.nix   | 130 ++++++++++++++++++++++++++++++++----------------
 3 files changed, 116 insertions(+), 45 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index cfd51fba257e..8d67d0b2166f 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -3,11 +3,38 @@ let
   lib = pkgs.lib;
   sources = lib.sourceFilesBySuffices ./. [".xml"];
   sources-langs = ./languages-frameworks;
+
+  libDocFragments = lib.mapAttrsToList
+    (name: value:
+      let
+        pos = builtins.unsafeGetAttrPos name lib;
+      in ''
+        <section>
+          <title>${name}</title>
+          <para>${pos.file}:${toString pos.line}</para>
+
+        ${value}
+        </section>
+      ''
+    )
+    lib.docs;
+
+  libListDocs = pkgs.writeTextDir "lib-funcs.xml"
+    ''
+      <chapter xmlns="http://docbook.org/ns/docbook"
+        xmlns:xlink="http://www.w3.org/1999/xlink"
+        xml:id="chap-lib-functions">
+
+        <title>Functions reference</title>
+
+        ${lib.concatStringsSep "\n" libDocFragments}
+      </chapter>
+    '';
+
 in
 pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
 
-
   buildInputs = with pkgs; [ pandoc libxml2 libxslt zip ];
 
   xsltFlags = ''
@@ -41,6 +68,7 @@ pkgs.stdenv.mkDerivation {
   ''
     ln -s '${sources}/'*.xml .
     mkdir ./languages-frameworks
+    cp -s '${libListDocs}'/* ./
     cp -s '${sources-langs}'/* ./languages-frameworks
   ''
   + toDocbook {
diff --git a/doc/manual.xml b/doc/manual.xml
index 75bd21557fd1..57c64c51c1d8 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -16,6 +16,7 @@
   <xi:include href="cross-compilation.xml" />
   <xi:include href="configuration.xml" />
   <xi:include href="functions.xml" />
+  <xi:include href="lib-funcs.xml" />
   <xi:include href="meta.xml" />
   <xi:include href="languages-frameworks/index.xml" />
   <xi:include href="package-notes.xml" />
diff --git a/lib/lists.nix b/lib/lists.nix
index 8f67c6bb0ca3..db4d75eaa043 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -1,36 +1,61 @@
 # General list operations.
 { lib }:
 with lib.trivial;
+with lib.docs;
 
 rec {
 
   inherit (builtins) head tail length isList elemAt concatLists filter elem genList;
 
-  /*  Create a list consisting of a single element.  `singleton x' is
-      sometimes more convenient with respect to indentation than `[x]'
-      when x spans multiple lines.
 
-      Example:
-        singleton "foo"
-        => [ "foo" ]
-  */
+  docs.singleton = mkDoc {
+    description = ''
+      Create a list consisting of a single element. <literal>singleton
+      x</literal> is sometimes more convenient with respect to
+      indentation than <literal>[x]</literal> when
+      <literal>x</literal> spans multiple lines.
+    '';
+
+    examples =[
+      { title = "singleton returns a single-element list";
+        body = ''
+          singleton "foo"
+          => [ "foo" ]
+        '';
+      }
+    ];
+  };
   singleton = x: [x];
 
-  /* “right fold” a binary function `op' between successive elements of
-     `list' with `nul' as the starting value, i.e.,
-     `foldr op nul [x_1 x_2 ... x_n] == op x_1 (op x_2 ... (op x_n nul))'.
-     Type:
-       foldr :: (a -> b -> b) -> b -> [a] -> b
 
-     Example:
-       concat = foldr (a: b: a + b) "z"
-       concat [ "a" "b" "c" ]
-       => "abcz"
-       # different types
-       strange = foldr (int: str: toString (int + 1) + str) "a"
-       strange [ 1 2 3 4 ]
-       => "2345a"
-  */
+  docs.foldr = mkDoc {
+    description = ''
+      "Right fold" a binary function <literal>op</literal> between
+      successive elements of <literal>list</literal> with
+      <literal>nul</literal> as the starting value, i.e.,
+      <literal>fold op nul [x_1 x_2 ... x_n] == op x_1 (op x_2 ... (op x_n nul))</literal>.
+      (This is Haskell's <literal>foldr</literal>).
+
+      Type: foldr :: (a -> b -> b) -> b -> [a] -> b
+    '';
+
+    examples =[
+      { title = "constructing a concat function with foldr";
+        body = ''
+          concat = fold (a: b: a + b) "z"
+          concat [ "a" "b" "c" ]
+          => "abcz"
+        '';
+      }
+      { title = "foldr across different types";
+        body = ''
+          strange = foldr (int: str: toString (int + 1) + str) "a"
+          strange [ 1 2 3 4 ]
+          => "2345a"
+        '';
+      }
+    ];
+  };
   foldr = op: nul: list:
     let
       len = length list;
@@ -40,26 +65,40 @@ rec {
         else op (elemAt list n) (fold' (n + 1));
     in fold' 0;
 
-  /* `fold' is an alias of `foldr' for historic reasons */
-  # FIXME(Profpatsch): deprecate?
-  fold = foldr;
-
 
-  /* “left fold”, like `foldr', but from the left:
-     `foldl op nul [x_1 x_2 ... x_n] == op (... (op (op nul x_1) x_2) ... x_n)`.
-
-     Type:
-       foldl :: (b -> a -> b) -> b -> [a] -> b
+  docs.fold = mkDoc {
+    description = ''
+      <literal>fold</literal> is a deprecated alias of
+      <literal>foldr</literal>.
+    '';
+  };
+  fold = foldr;
 
-     Example:
-       lconcat = foldl (a: b: a + b) "z"
-       lconcat [ "a" "b" "c" ]
-       => "zabc"
-       # different types
-       lstrange = foldl (str: int: str + toString (int + 1)) ""
-       strange [ 1 2 3 4 ]
-       => "a2345"
-  */
+  docs.foldl = mkDoc {
+    description = ''
+      Left fold, like <literal>foldr</literal>, but from the left:
+      <literal>foldl op nul [x_1 x_2 ... x_n] == op (... (op (op nul x_1) x_2) ... x_n)</literal>.
+
+      Type: foldl :: (b -> a -> b) -> b -> [a] -> b
+    '';
+
+    examples =[
+      { title = "implementing an lconcat with foldl";
+        body = ''
+          lconcat = foldl (a: b: a + b) "z"
+          lconcat [ "a" "b" "c" ]
+          => "zabc"
+        '';
+      }
+      { title = "foldr with different types";
+        body = ''
+          lstrange = foldl (str: int: str + toString (int + 1)) ""
+          strange [ 1 2 3 4 ]
+          => "a2345"
+        '';
+      }
+    ];
+  };
   foldl = op: nul: list:
     let
       len = length list;
@@ -69,12 +108,15 @@ rec {
         else op (foldl' (n - 1)) (elemAt list n);
     in foldl' (length list - 1);
 
-  /* Strict version of `foldl'.
+  docs.foldl' = mkDoc {
+    description = ''
+      Strict version of <literal>foldl</literal>.
 
-     The difference is that evaluation is forced upon access. Usually used
-     with small whole results (in contract with lazily-generated list or large
-     lists where only a part is consumed.)
-  */
+      The difference is that evaluation is forced upon access. Usually
+      used with small whole results (in contract with lazily-generated
+      list or large lists where only a part is consumed.)
+    '';
+  };
   foldl' = builtins.foldl' or foldl;
 
   /* Map with index starting from 0
