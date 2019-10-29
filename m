From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:13 +0000
Message-ID: <72244.patch.f9ceaa66f66b@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/f9ceaa66f66b946fd7a4fa4d408bb693ded9aa9f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/texlive.org | 72 +++++++++++++++++++++++
 doc/languages-frameworks/texlive.xml | 88 ----------------------------
 2 files changed, 72 insertions(+), 88 deletions(-)
 create mode 100644 doc/languages-frameworks/texlive.org
 delete mode 100644 doc/languages-frameworks/texlive.xml

diff --git a/doc/languages-frameworks/texlive.org b/doc/languages-frameworks/texlive.org
new file mode 100644
index 000000000000..de796fedebc0
--- /dev/null
+++ b/doc/languages-frameworks/texlive.org
@@ -0,0 +1,72 @@
+* TeX Live
+  :PROPERTIES:
+  :CUSTOM_ID: sec-language-texlive
+  :END:
+
+Since release 15.09 there is a new TeX Live packaging that lives
+entirely under attribute =texlive=.
+
+** User's guide
+   :PROPERTIES:
+   :CUSTOM_ID: sec-language-texlive-users-guide
+   :END:
+
+- For basic usage just pull =texlive.combined.scheme-basic= for an
+  environment with basic LaTeX support.
+
+- It typically won't work to use separately installed packages together.
+  Instead, you can build a custom set of packages like this:
+
+  #+BEGIN_EXAMPLE
+    texlive.combine {
+      inherit (texlive) scheme-small collection-langkorean algorithms cm-super;
+    }
+  #+END_EXAMPLE
+
+  There are all the schemes, collections and a few thousand packages, as
+  defined upstream (perhaps with tiny differences).
+
+- By default you only get executables and files needed during runtime,
+  and a little documentation for the core packages. To change that, you
+  need to add =pkgFilter= function to =combine=.
+
+  #+BEGIN_EXAMPLE
+    texlive.combine {
+      # inherit (texlive) whatever-you-want;
+      pkgFilter = pkg:
+        pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "cm-super";
+      # elem tlType [ "run" "bin" "doc" "source" ]
+      # there are also other attributes: version, name
+    }
+  #+END_EXAMPLE
+
+- You can list packages e.g. by =nix repl=.
+
+  #+BEGIN_EXAMPLE
+    $ nix repl
+    nix-repl> :l <nixpkgs>
+    nix-repl> texlive.collection-<TAB>
+  #+END_EXAMPLE
+
+- Note that the wrapper assumes that the result has a chance to be
+  useful. For example, the core executables should be present, as well
+  as some core data files. The supported way of ensuring this is by
+  including some scheme, for example =scheme-basic=, into the
+  combination.
+
+** Known problems
+   :PROPERTIES:
+   :CUSTOM_ID: sec-language-texlive-known-problems
+   :END:
+
+- Some tools are still missing, e.g. luajittex;
+
+- some apps aren't packaged/tested yet (asymptote, biber, etc.);
+
+- feature/bug: when a package is rejected by =pkgFilter=, its
+  dependencies are still propagated;
+
+- in case of any bugs or feature requests, file a github issue or better
+  a pull request and /cc @vcunat.
+
+
diff --git a/doc/languages-frameworks/texlive.xml b/doc/languages-frameworks/texlive.xml
deleted file mode 100644
index 7876cc213b66..000000000000
--- a/doc/languages-frameworks/texlive.xml
+++ /dev/null
@@ -1,88 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-language-texlive">
- <title>TeX Live</title>
-
- <para>
-  Since release 15.09 there is a new TeX Live packaging that lives entirely under attribute <varname>texlive</varname>.
- </para>
-
- <section xml:id="sec-language-texlive-users-guide">
-  <title>User's guide</title>
-
-  <itemizedlist>
-   <listitem>
-    <para>
-     For basic usage just pull <varname>texlive.combined.scheme-basic</varname> for an environment with basic LaTeX support.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     It typically won't work to use separately installed packages together. Instead, you can build a custom set of packages like this:
-<programlisting>
-texlive.combine {
-  inherit (texlive) scheme-small collection-langkorean algorithms cm-super;
-}
-</programlisting>
-     There are all the schemes, collections and a few thousand packages, as defined upstream (perhaps with tiny differences).
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     By default you only get executables and files needed during runtime, and a little documentation for the core packages. To change that, you need to add <varname>pkgFilter</varname> function to <varname>combine</varname>.
-<programlisting>
-texlive.combine {
-  # inherit (texlive) whatever-you-want;
-  pkgFilter = pkg:
-    pkg.tlType == "run" || pkg.tlType == "bin" || pkg.pname == "cm-super";
-  # elem tlType [ "run" "bin" "doc" "source" ]
-  # there are also other attributes: version, name
-}
-</programlisting>
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     You can list packages e.g. by <command>nix repl</command>.
-<programlisting><![CDATA[
-$ nix repl
-nix-repl> :l <nixpkgs>
-nix-repl> texlive.collection-<TAB>
-]]></programlisting>
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Note that the wrapper assumes that the result has a chance to be useful. For example, the core executables should be present, as well as some core data files. The supported way of ensuring this is by including some scheme, for example <varname>scheme-basic</varname>, into the combination.
-    </para>
-   </listitem>
-  </itemizedlist>
- </section>
-
- <section xml:id="sec-language-texlive-known-problems">
-  <title>Known problems</title>
-
-  <itemizedlist>
-   <listitem>
-    <para>
-     Some tools are still missing, e.g. luajittex;
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     some apps aren't packaged/tested yet (asymptote, biber, etc.);
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     feature/bug: when a package is rejected by <varname>pkgFilter</varname>, its dependencies are still propagated;
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     in case of any bugs or feature requests, file a github issue or better a pull request and /cc @vcunat.
-    </para>
-   </listitem>
-  </itemizedlist>
- </section>
-</section>
