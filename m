From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:09 +0000
Message-ID: <72244.patch.099c794f97b2@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/099c794f97b2076e458bf45a24a0e1627f81dba5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/ocaml.org | 86 ++++++++++++++++++++++++++++++
 doc/languages-frameworks/ocaml.xml | 73 -------------------------
 2 files changed, 86 insertions(+), 73 deletions(-)
 create mode 100644 doc/languages-frameworks/ocaml.org
 delete mode 100644 doc/languages-frameworks/ocaml.xml

diff --git a/doc/languages-frameworks/ocaml.org b/doc/languages-frameworks/ocaml.org
new file mode 100644
index 000000000000..b1d354c1371c
--- /dev/null
+++ b/doc/languages-frameworks/ocaml.org
@@ -0,0 +1,86 @@
+* OCaml
+  :PROPERTIES:
+  :CUSTOM_ID: sec-language-ocaml
+  :END:
+
+OCaml libraries should be installed in
+=$(out)/lib/ocaml/${ocaml.version}/site-lib/=. Such directories are
+automatically added to the =$OCAMLPATH= environment variable when
+building another package that depends on them or when opening a
+=nix-shell=.
+
+Given that most of the OCaml ecosystem is now built with dune, nixpkgs
+includes a convenience build support function called =buildDunePackage=
+that will build an OCaml package using dune, OCaml and findlib and any
+additional dependencies provided as =buildInputs= or
+=propagatedBuildInputs=.
+
+Here is a simple package example. It defines an (optional) attribute
+=minimumOCamlVersion= that will be used to throw a descriptive
+evaluation error if building with an older OCaml is attempted. It uses
+the =fetchFromGitHub= fetcher to get its source. It sets the =doCheck=
+(optional) attribute to =true= which means that tests will be run with
+=dune runtest -p angstrom= after the build (=dune build -p angstrom=) is
+complete. It uses =alcotest= as a build input (because it is needed to
+run the tests) and =bigstringaf= and =result= as propagated build inputs
+(thus they will also be available to libraries depending on this
+library). The library will be installed using the =angstrom.install=
+file that dune generates.
+
+#+BEGIN_EXAMPLE
+  { stdenv, fetchFromGitHub, buildDunePackage, alcotest, result, bigstringaf }:
+
+  buildDunePackage rec {
+    pname = "angstrom";
+    version = "0.10.0";
+
+    minimumOCamlVersion = "4.03";
+
+    src = fetchFromGitHub {
+      owner  = "inhabitedtype";
+      repo   = pname;
+      rev    = version;
+      sha256 = "0lh6024yf9ds0nh9i93r9m6p5psi8nvrqxl5x7jwl13zb0r9xfpw";
+    };
+
+    buildInputs = [ alcotest ];
+    propagatedBuildInputs = [ bigstringaf result ];
+    doCheck = true;
+
+    meta = {
+      homepage = https://github.com/inhabitedtype/angstrom;
+      description = "OCaml parser combinators built for speed and memory efficiency";
+      license = stdenv.lib.licenses.bsd3;
+      maintainers = with stdenv.lib.maintainers; [ sternenseemann ];
+    };
+  }
+#+END_EXAMPLE
+
+Here is a second example, this time using a source archive generated
+with =dune-release=. It is a good idea to use this archive when it is
+available as it will usually contain substituted variables such as a
+=%%VERSION%%= field. This library does not depend on any other OCaml
+library and no tests are run after building it.
+
+#+BEGIN_EXAMPLE
+  { stdenv, fetchurl, buildDunePackage }:
+
+  buildDunePackage rec {
+    pname = "wtf8";
+    version = "1.0.1";
+
+    minimumOCamlVersion = "4.01";
+
+    src = fetchurl {
+      url = "https://github.com/flowtype/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+      sha256 = "1msg3vycd3k8qqj61sc23qks541cxpb97vrnrvrhjnqxsqnh6ygq";
+    };
+
+    meta = with stdenv.lib; {
+      homepage = https://github.com/flowtype/ocaml-wtf8;
+      description = "WTF-8 is a superset of UTF-8 that allows unpaired surrogates.";
+      license = licenses.mit;
+      maintainers = [ maintainers.eqyiel ];
+    };
+  }
+#+END_EXAMPLE
diff --git a/doc/languages-frameworks/ocaml.xml b/doc/languages-frameworks/ocaml.xml
deleted file mode 100644
index a0ea209b493c..000000000000
--- a/doc/languages-frameworks/ocaml.xml
+++ /dev/null
@@ -1,73 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-language-ocaml">
- <title>OCaml</title>
-
- <para>
-  OCaml libraries should be installed in <literal>$(out)/lib/ocaml/${ocaml.version}/site-lib/</literal>. Such directories are automatically added to the <literal>$OCAMLPATH</literal> environment variable when building another package that depends on them or when opening a <literal>nix-shell</literal>.
- </para>
-
- <para>
-  Given that most of the OCaml ecosystem is now built with dune, nixpkgs includes a convenience build support function called <literal>buildDunePackage</literal> that will build an OCaml package using dune, OCaml and findlib and any additional dependencies provided as <literal>buildInputs</literal> or <literal>propagatedBuildInputs</literal>.
- </para>
-
- <para>
-  Here is a simple package example. It defines an (optional) attribute <literal>minimumOCamlVersion</literal> that will be used to throw a descriptive evaluation error if building with an older OCaml is attempted. It uses the <literal>fetchFromGitHub</literal> fetcher to get its source. It sets the <literal>doCheck</literal> (optional) attribute to <literal>true</literal> which means that tests will be run with <literal>dune runtest -p angstrom</literal> after the build (<literal>dune build -p angstrom</literal>) is complete. It uses <literal>alcotest</literal> as a build input (because it is needed to run the tests) and <literal>bigstringaf</literal> and <literal>result</literal> as propagated build inputs (thus they will also be available to libraries depending on this library). The library will be installed using the <literal>angstrom.install</literal> file that dune generates.
- </para>
-
-<programlisting>
-{ stdenv, fetchFromGitHub, buildDunePackage, alcotest, result, bigstringaf }:
-
-buildDunePackage rec {
-  pname = "angstrom";
-  version = "0.10.0";
-
-  minimumOCamlVersion = "4.03";
-
-  src = fetchFromGitHub {
-    owner  = "inhabitedtype";
-    repo   = pname;
-    rev    = version;
-    sha256 = "0lh6024yf9ds0nh9i93r9m6p5psi8nvrqxl5x7jwl13zb0r9xfpw";
-  };
-
-  buildInputs = [ alcotest ];
-  propagatedBuildInputs = [ bigstringaf result ];
-  doCheck = true;
-
-  meta = {
-    homepage = https://github.com/inhabitedtype/angstrom;
-    description = "OCaml parser combinators built for speed and memory efficiency";
-    license = stdenv.lib.licenses.bsd3;
-    maintainers = with stdenv.lib.maintainers; [ sternenseemann ];
-  };
-}
-</programlisting>
-
- <para>
-  Here is a second example, this time using a source archive generated with <literal>dune-release</literal>. It is a good idea to use this archive when it is available as it will usually contain substituted variables such as a <literal>%%VERSION%%</literal> field. This library does not depend on any other OCaml library and no tests are run after building it.
- </para>
-
-<programlisting>
-{ stdenv, fetchurl, buildDunePackage }:
-
-buildDunePackage rec {
-  pname = "wtf8";
-  version = "1.0.1";
-
-  minimumOCamlVersion = "4.01";
-
-  src = fetchurl {
-    url = "https://github.com/flowtype/ocaml-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    sha256 = "1msg3vycd3k8qqj61sc23qks541cxpb97vrnrvrhjnqxsqnh6ygq";
-  };
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/flowtype/ocaml-wtf8;
-    description = "WTF-8 is a superset of UTF-8 that allows unpaired surrogates.";
-    license = licenses.mit;
-    maintainers = [ maintainers.eqyiel ];
-  };
-}
-</programlisting>
-</section>
