From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] docbook -> org
Date: Tue, 29 Oct 2019 12:02:11 +0000
Message-ID: <72244.patch.c3c3cf22a5eb@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/c3c3cf22a5ebdd5eebd6fbb53723b9afd4f6bd56
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/qt.org | 146 +++++++++++++++++++++++++++++++
 doc/languages-frameworks/qt.xml | 149 --------------------------------
 2 files changed, 146 insertions(+), 149 deletions(-)
 create mode 100644 doc/languages-frameworks/qt.org
 delete mode 100644 doc/languages-frameworks/qt.xml

diff --git a/doc/languages-frameworks/qt.org b/doc/languages-frameworks/qt.org
new file mode 100644
index 000000000000..0c4418fe3415
--- /dev/null
+++ b/doc/languages-frameworks/qt.org
@@ -0,0 +1,146 @@
+* Qt
+  :PROPERTIES:
+  :CUSTOM_ID: sec-language-qt
+  :END:
+
+This section describes the differences between Nix expressions for Qt
+libraries and applications and Nix expressions for other C++ software.
+Some knowledge of the latter is assumed. There are primarily two
+problems which the Qt infrastructure is designed to address: ensuring
+consistent versioning of all dependencies and finding dependencies at
+runtime.
+
+#+BEGIN_EXAMPLE
+  { mkDerivation, lib, qtbase }: 
+
+  mkDerivation { 
+    pname = "myapp";
+    version = "1.0";
+
+    buildInputs = [ qtbase ]; 
+  }
+     
+#+END_EXAMPLE
+
+- Import =mkDerivation= and Qt (such as =qtbase= modules directly. /Do
+  not/ import Qt package sets; the Qt versions of dependencies may not
+  be coherent, causing build and runtime failures.
+
+- Use =mkDerivation= instead of =stdenv.mkDerivation=. =mkDerivation= is
+  a wrapper around =stdenv.mkDerivation= which applies some Qt-specific
+  settings. This deriver accepts the same arguments as
+  =stdenv.mkDerivation=; refer to [[#chap-stdenv][???]] for details.
+
+  To use another deriver instead of =stdenv.mkDerivation=, use
+  =mkDerivationWith=:
+
+  #+BEGIN_EXAMPLE
+    mkDerivationWith myDeriver {
+      # ...
+    }
+  #+END_EXAMPLE
+
+  If you cannot use =mkDerivationWith=, please refer to
+  [[#qt-runtime-dependencies][formalpara_title]].
+
+- =mkDerivation= accepts the same arguments as =stdenv.mkDerivation=,
+  such as =buildInputs=.
+
+*Locating runtime dependencies.*
+
+Qt applications need to be wrapped to find runtime dependencies. If you
+cannot use =mkDerivation= or =mkDerivationWith= above, include
+=wrapQtAppsHook= in =nativeBuildInputs=:
+
+#+BEGIN_EXAMPLE
+  stdenv.mkDerivation {
+    # ...
+
+    nativeBuildInputs = [ wrapQtAppsHook ];
+  }
+#+END_EXAMPLE
+
+Entries added to =qtWrapperArgs= are used to modify the wrappers created
+by =wrapQtAppsHook=. The entries are passed as arguments to
+[[#fun-wrapProgram][???]].
+
+#+BEGIN_EXAMPLE
+  mkDerivation {
+    # ...
+
+    qtWrapperArgs = [ ''--prefix PATH : /path/to/bin'' ];
+  }
+#+END_EXAMPLE
+
+Set =dontWrapQtApps= to stop applications from being wrapped
+automatically. It is required to wrap applications manually with
+=wrapQtApp=, using the syntax of [[#fun-wrapProgram][???]]:
+
+#+BEGIN_EXAMPLE
+  mkDerivation {
+    # ...
+
+    dontWrapQtApps = true;
+    preFixup = ''
+        wrapQtApp "$out/bin/myapp" --prefix PATH : /path/to/bin
+    '';
+  }
+#+END_EXAMPLE
+
+#+BEGIN_QUOTE
+  *Note*
+
+  =wrapQtAppsHook= ignores files that are non-ELF executables. This
+  means that scripts won't be automatically wrapped so you'll need to
+  manually wrap them as previously mentioned. An example of when you'd
+  always need to do this is with Python applications that use PyQT.
+#+END_QUOTE
+
+Libraries are built with every available version of Qt. Use the
+=meta.broken= attribute to disable the package for unsupported Qt
+versions:
+
+#+BEGIN_EXAMPLE
+  mkDerivation {
+    # ...
+
+    # Disable this library with Qt < 5.9.0
+    meta.broken = builtins.compareVersions qtbase.version "5.9.0" < 0;
+  }
+#+END_EXAMPLE
+
+*Adding a library to Nixpkgs.*
+
+Add a Qt library to =all-packages.nix= by adding it to the collection
+inside =mkLibsForQt5=. This ensures that the library is built with every
+available version of Qt as needed.
+
+#+BEGIN_EXAMPLE
+  {
+    # ...
+
+    mkLibsForQt5 = self: with self; {
+      # ...
+
+      mylib = callPackage ../path/to/mylib {};
+    };
+
+    # ...
+  }
+#+END_EXAMPLE
+
+*Adding an application to Nixpkgs.*
+
+Add a Qt application to =all-packages.nix= using
+=libsForQt5.callPackage= instead of the usual =callPackage=. The former
+ensures that all dependencies are built with the same version of Qt.
+
+#+BEGIN_EXAMPLE
+  {
+    # ...
+
+    myapp = libsForQt5.callPackage ../path/to/myapp/ {};
+
+    # ...
+  }
+#+END_EXAMPLE
diff --git a/doc/languages-frameworks/qt.xml b/doc/languages-frameworks/qt.xml
deleted file mode 100644
index 8d97de504ad3..000000000000
--- a/doc/languages-frameworks/qt.xml
+++ /dev/null
@@ -1,149 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-language-qt">
- <title>Qt</title>
-
- <para>
-  This section describes the differences between Nix expressions for Qt libraries and applications and Nix expressions for other C++ software. Some knowledge of the latter is assumed. There are primarily two problems which the Qt infrastructure is designed to address: ensuring consistent versioning of all dependencies and finding dependencies at runtime.
- </para>
-
- <example xml:id='qt-default-nix'>
-  <title>Nix expression for a Qt package (<filename>default.nix</filename>)</title>
-<programlisting>
-{ mkDerivation, lib, qtbase }: <co xml:id='qt-default-nix-co-1' />
-
-mkDerivation { <co xml:id='qt-default-nix-co-2' />
-  pname = "myapp";
-  version = "1.0";
-
-  buildInputs = [ qtbase ]; <co xml:id='qt-default-nix-co-3' />
-}
-   </programlisting>
- </example>
-
- <calloutlist>
-  <callout arearefs='qt-default-nix-co-1'>
-   <para>
-    Import <literal>mkDerivation</literal> and Qt (such as <literal>qtbase</literal> modules directly. <emphasis>Do not</emphasis> import Qt package sets; the Qt versions of dependencies may not be coherent, causing build and runtime failures.
-   </para>
-  </callout>
-  <callout arearefs='qt-default-nix-co-2'>
-   <para>
-    Use <literal>mkDerivation</literal> instead of <literal>stdenv.mkDerivation</literal>. <literal>mkDerivation</literal> is a wrapper around <literal>stdenv.mkDerivation</literal> which applies some Qt-specific settings. This deriver accepts the same arguments as <literal>stdenv.mkDerivation</literal>; refer to <xref linkend='chap-stdenv' /> for details.
-   </para>
-   <para>
-    To use another deriver instead of <literal>stdenv.mkDerivation</literal>, use <literal>mkDerivationWith</literal>:
-<programlisting>
-mkDerivationWith myDeriver {
-  # ...
-}
-</programlisting>
-    If you cannot use <literal>mkDerivationWith</literal>, please refer to <xref linkend='qt-runtime-dependencies' />.
-   </para>
-  </callout>
-  <callout arearefs='qt-default-nix-co-3'>
-   <para>
-    <literal>mkDerivation</literal> accepts the same arguments as <literal>stdenv.mkDerivation</literal>, such as <literal>buildInputs</literal>.
-   </para>
-  </callout>
- </calloutlist>
-
- <formalpara xml:id='qt-runtime-dependencies'>
-  <title>Locating runtime dependencies</title>
-  <para>
-   Qt applications need to be wrapped to find runtime dependencies. If you cannot use <literal>mkDerivation</literal> or <literal>mkDerivationWith</literal> above, include <literal>wrapQtAppsHook</literal> in <literal>nativeBuildInputs</literal>:
-<programlisting>
-stdenv.mkDerivation {
-  # ...
-
-  nativeBuildInputs = [ wrapQtAppsHook ];
-}
-</programlisting>
-  </para>
- </formalpara>
-
- <para>
-  Entries added to <literal>qtWrapperArgs</literal> are used to modify the wrappers created by <literal>wrapQtAppsHook</literal>. The entries are passed as arguments to <xref linkend='fun-wrapProgram' />.
-<programlisting>
-mkDerivation {
-  # ...
-
-  qtWrapperArgs = [ ''--prefix PATH : /path/to/bin'' ];
-}
-</programlisting>
- </para>
-
- <para>
-  Set <literal>dontWrapQtApps</literal> to stop applications from being wrapped automatically. It is required to wrap applications manually with <literal>wrapQtApp</literal>, using the syntax of <xref linkend='fun-wrapProgram' />:
-<programlisting>
-mkDerivation {
-  # ...
-
-  dontWrapQtApps = true;
-  preFixup = ''
-      wrapQtApp "$out/bin/myapp" --prefix PATH : /path/to/bin
-  '';
-}
-</programlisting>
- </para>
-
- <note>
-  <para>
-   <literal>wrapQtAppsHook</literal> ignores files that are non-ELF executables. This means that scripts won't be automatically wrapped so you'll need to manually wrap them as previously mentioned. An example of when you'd always need to do this is with Python applications that use PyQT.
-  </para>
- </note>
-
- <para>
-  Libraries are built with every available version of Qt. Use the <literal>meta.broken</literal> attribute to disable the package for unsupported Qt versions:
-<programlisting>
-mkDerivation {
-  # ...
-
-  # Disable this library with Qt &lt; 5.9.0
-  meta.broken = builtins.compareVersions qtbase.version "5.9.0" &lt; 0;
-}
-</programlisting>
- </para>
-
- <formalpara>
-  <title>Adding a library to Nixpkgs</title>
-  <para>
-   Add a Qt library to <filename>all-packages.nix</filename> by adding it to the collection inside <literal>mkLibsForQt5</literal>. This ensures that the library is built with every available version of Qt as needed.
-   <example xml:id='qt-library-all-packages-nix'>
-    <title>Adding a Qt library to <filename>all-packages.nix</filename></title>
-<programlisting>
-{
-  # ...
-
-  mkLibsForQt5 = self: with self; {
-    # ...
-
-    mylib = callPackage ../path/to/mylib {};
-  };
-
-  # ...
-}
-</programlisting>
-   </example>
-  </para>
- </formalpara>
-
- <formalpara>
-  <title>Adding an application to Nixpkgs</title>
-  <para>
-   Add a Qt application to <filename>all-packages.nix</filename> using <literal>libsForQt5.callPackage</literal> instead of the usual <literal>callPackage</literal>. The former ensures that all dependencies are built with the same version of Qt.
-   <example xml:id='qt-application-all-packages-nix'>
-    <title>Adding a Qt application to <filename>all-packages.nix</filename></title>
-<programlisting>
-{
-  # ...
-
-  myapp = libsForQt5.callPackage ../path/to/myapp/ {};
-
-  # ...
-}
-</programlisting>
-   </example>
-  </para>
- </formalpara>
-</section>
