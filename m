From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:06 +0000
Message-ID: <72244.patch.ab4761490f9b@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/ab4761490f9b58cea70cb5125fff8b5930cc3c0f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/index.org | 11 ++++++++++
 doc/languages-frameworks/index.xml | 32 ------------------------------
 2 files changed, 11 insertions(+), 32 deletions(-)
 create mode 100644 doc/languages-frameworks/index.org
 delete mode 100644 doc/languages-frameworks/index.xml

diff --git a/doc/languages-frameworks/index.org b/doc/languages-frameworks/index.org
new file mode 100644
index 000000000000..4718510fe0a7
--- /dev/null
+++ b/doc/languages-frameworks/index.org
@@ -0,0 +1,11 @@
+* Languages and frameworks
+  :PROPERTIES:
+  :CUSTOM_ID: chap-language-support
+  :END:
+
+The [[#chap-stdenv][standard build environment]] makes it easy to build
+typical Autotools-based packages with very little code. Any other kind
+of package can be accomodated by overriding the appropriate phases of
+=stdenv=. However, there are specialised functions in Nixpkgs to easily
+build packages for other programming languages, such as Perl or Haskell.
+These are described in this chapter.
diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
deleted file mode 100644
index 9364c764bbf9..000000000000
--- a/doc/languages-frameworks/index.xml
+++ /dev/null
@@ -1,32 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="chap-language-support">
- <title>Languages and frameworks</title>
- <para>
-  The <link linkend="chap-stdenv">standard build environment</link> makes it easy to build typical Autotools-based packages with very little code. Any other kind of package can be accomodated by overriding the appropriate phases of <literal>stdenv</literal>. However, there are specialised functions in Nixpkgs to easily build packages for other programming languages, such as Perl or Haskell. These are described in this chapter.
- </para>
- <xi:include href="android.section.xml" />
- <xi:include href="beam.xml" />
- <xi:include href="bower.xml" />
- <xi:include href="coq.xml" />
- <xi:include href="crystal.section.xml" />
- <xi:include href="emscripten.section.xml" />
- <xi:include href="gnome.xml" />
- <xi:include href="go.xml" />
- <xi:include href="haskell.section.xml" />
- <xi:include href="idris.section.xml" />
- <xi:include href="ios.section.xml" />
- <xi:include href="java.xml" />
- <xi:include href="lua.xml" />
- <xi:include href="node.section.xml" />
- <xi:include href="ocaml.xml" />
- <xi:include href="perl.xml" />
- <xi:include href="python.section.xml" />
- <xi:include href="qt.xml" />
- <xi:include href="r.section.xml" />
- <xi:include href="ruby.xml" />
- <xi:include href="rust.section.xml" />
- <xi:include href="texlive.xml" />
- <xi:include href="titanium.section.xml" />
- <xi:include href="vim.section.xml" />
-</chapter>
