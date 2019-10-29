From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:03 +0000
Message-ID: <72244.patch.d0eeefdc1288@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/d0eeefdc1288b8e48db0d49e03e103170615648e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/coq.org | 54 ++++++++++++++++++++++++++++++++
 doc/languages-frameworks/coq.xml | 52 ------------------------------
 2 files changed, 54 insertions(+), 52 deletions(-)
 create mode 100644 doc/languages-frameworks/coq.org
 delete mode 100644 doc/languages-frameworks/coq.xml

diff --git a/doc/languages-frameworks/coq.org b/doc/languages-frameworks/coq.org
new file mode 100644
index 000000000000..f028ef6b5777
--- /dev/null
+++ b/doc/languages-frameworks/coq.org
@@ -0,0 +1,54 @@
+* Coq
+  :PROPERTIES:
+  :CUSTOM_ID: sec-language-coq
+  :END:
+
+Coq libraries should be installed in
+=$(out)/lib/coq/${coq.coq-version}/user-contrib/=. Such directories are
+automatically added to the =$COQPATH= environment variable by the hook
+defined in the Coq derivation.
+
+Some extensions (plugins) might require OCaml and sometimes other OCaml
+packages. The =coq.ocamlPackages= attribute can be used to depend on the
+same package set Coq was built against.
+
+Coq libraries may be compatible with some specific versions of Coq only.
+The =compatibleCoqVersions= attribute is used to precisely select those
+versions of Coq that are compatible with this derivation.
+
+Here is a simple package example. It is a pure Coq library, thus it
+depends on Coq. It builds on the Mathematical Components library, thus
+it also takes =mathcomp= as =buildInputs=. Its =Makefile= has been
+generated using =coq_makefile= so we only have to set the =$COQLIB=
+variable at install time.
+
+#+BEGIN_EXAMPLE
+  { stdenv, fetchFromGitHub, coq, mathcomp }:
+
+  stdenv.mkDerivation rec {
+    name = "coq${coq.coq-version}-multinomials-${version}";
+    version = "1.0";
+    src = fetchFromGitHub {
+      owner = "math-comp";
+      repo = "multinomials";
+      rev = version;
+      sha256 = "1qmbxp1h81cy3imh627pznmng0kvv37k4hrwi2faa101s6bcx55m";
+    };
+
+    buildInputs = [ coq ];
+    propagatedBuildInputs = [ mathcomp ];
+
+    installFlags = "COQLIB=$(out)/lib/coq/${coq.coq-version}/";
+
+    meta = {
+      description = "A Coq/SSReflect Library for Monoidal Rings and Multinomials";
+      inherit (src.meta) homepage;
+      license = stdenv.lib.licenses.cecill-b;
+      inherit (coq.meta) platforms;
+    };
+
+    passthru = {
+      compatibleCoqVersions = v: builtins.elem v [ "8.5" "8.6" "8.7" ];
+    };
+  }
+#+END_EXAMPLE
diff --git a/doc/languages-frameworks/coq.xml b/doc/languages-frameworks/coq.xml
deleted file mode 100644
index 86d9226166f5..000000000000
--- a/doc/languages-frameworks/coq.xml
+++ /dev/null
@@ -1,52 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-language-coq">
- <title>Coq</title>
-
- <para>
-  Coq libraries should be installed in <literal>$(out)/lib/coq/${coq.coq-version}/user-contrib/</literal>. Such directories are automatically added to the <literal>$COQPATH</literal> environment variable by the hook defined in the Coq derivation.
- </para>
-
- <para>
-  Some extensions (plugins) might require OCaml and sometimes other OCaml packages. The <literal>coq.ocamlPackages</literal> attribute can be used to depend on the same package set Coq was built against.
- </para>
-
- <para>
-  Coq libraries may be compatible with some specific versions of Coq only. The <literal>compatibleCoqVersions</literal> attribute is used to precisely select those versions of Coq that are compatible with this derivation.
- </para>
-
- <para>
-  Here is a simple package example. It is a pure Coq library, thus it depends on Coq. It builds on the Mathematical Components library, thus it also takes <literal>mathcomp</literal> as <literal>buildInputs</literal>. Its <literal>Makefile</literal> has been generated using <literal>coq_makefile</literal> so we only have to set the <literal>$COQLIB</literal> variable at install time.
- </para>
-
-<programlisting>
-{ stdenv, fetchFromGitHub, coq, mathcomp }:
-
-stdenv.mkDerivation rec {
-  name = "coq${coq.coq-version}-multinomials-${version}";
-  version = "1.0";
-  src = fetchFromGitHub {
-    owner = "math-comp";
-    repo = "multinomials";
-    rev = version;
-    sha256 = "1qmbxp1h81cy3imh627pznmng0kvv37k4hrwi2faa101s6bcx55m";
-  };
-
-  buildInputs = [ coq ];
-  propagatedBuildInputs = [ mathcomp ];
-
-  installFlags = "COQLIB=$(out)/lib/coq/${coq.coq-version}/";
-
-  meta = {
-    description = "A Coq/SSReflect Library for Monoidal Rings and Multinomials";
-    inherit (src.meta) homepage;
-    license = stdenv.lib.licenses.cecill-b;
-    inherit (coq.meta) platforms;
-  };
-
-  passthru = {
-    compatibleCoqVersions = v: builtins.elem v [ "8.5" "8.6" "8.7" ];
-  };
-}
-</programlisting>
-</section>
