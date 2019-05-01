From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] package-specific-notes: convert from Markdown to Docbook
Date: Wed, 01 May 2019 22:36:34 +0000
Message-ID: <60682.patch.bfa2afb1f05f@nixpkgs.nixlore.dev>
In-Reply-To: <60682@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682/commits/bfa2afb1f05f2b9d377fe472dbad0fd49ed23fdb
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.xml                        |  2 +-
 doc/package-specific-notes.chapter.md | 52 ---------------------
 doc/package-specific-notes.xml        | 66 +++++++++++++++++++++++++++
 3 files changed, 67 insertions(+), 53 deletions(-)
 delete mode 100644 doc/package-specific-notes.chapter.md
 create mode 100644 doc/package-specific-notes.xml

diff --git a/doc/manual.xml b/doc/manual.xml
index ec6cf9153f76..7ea9ba3cab6e 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -7,7 +7,7 @@
  </info>
  <xi:include href="introduction.chapter.xml" />
  <xi:include href="quick-start.xml" />
- <xi:include href="package-specific-notes.chapter.xml" />
+ <xi:include href="package-specific-notes.xml" />
  <xi:include href="stdenv.xml" />
  <xi:include href="multiple-output.xml" />
  <xi:include href="cross-compilation.xml" />
diff --git a/doc/package-specific-notes.chapter.md b/doc/package-specific-notes.chapter.md
deleted file mode 100644
index d4d89faf4b90..000000000000
--- a/doc/package-specific-notes.chapter.md
+++ /dev/null
@@ -1,52 +0,0 @@
----
-title: Package-specific notes
-author: Michael Raskin
-date: 2019-05-01
----
-
-# Package-specific notes
-
-This chapters includes some notes that apply to specific packages and should
-answer some of the frequently asked questions.
-
-## OpenGL
-
-Packages that use OpenGL have NixOS desktop as their primary target. The
-current solution for loading the GPU-specific drivers is based on `libglvnd`
-and looks for the driver implementation in `LD_LIBRARY_PATH`. If you are using
-a non-NixOS GNU/Linux/X11 desktop with free software video drivers, consider
-launching OpenGL-dependent programs from Nixpkgs with Nixpkgs versions of
-`libglvnd` and `mesa_drivers` in `LD_LIBRARY_PATH`. For proprietary video
-drivers you might have luck with also adding the corresponding video driver
-package.
-
-## Locales
-
-To allow simultaneous use of packages linked against different versions of
-`glibc` with different locale archive formats Nixpkgs patches `glibc` to rely
-on `LOCALE_ARCHIVE` environment variable.
-
-On non-NixOS distributions this variable is obviously not set. This can cause
-regressions in language support or even crashes in some Nixpkgs-provided
-programs. The simplest way to mitigate this problem is exporting the
-`LOCALE_ARCHIVE` variable pointing to
-`${glibcLocales}/lib/locale/locale-archive`. The drawback (and the reason this
-is not the default) is the relatively large (a hundred MiB) size of the full
-set of locales. It is possible to build a custom set of locales by overriding
-parameters `allLocales` and `locales` of the package.
-
-## Unfree software
-
-All users of Nixpkgs are free software users, and many users (and developers)
-of Nixpkgs want to limit and tightly control their exposure to unfree
-software. At the same many users need (or want) to run some specific pieces of
-proprietary software. Nixpkgs includes some expressions for unfree software
-packages. By default unfree software cannot be installed and doesn't show up
-in searches. To allow installing unfree software in a single Nix invocation
-one can export `NIXPKGS_ALLOW_UNFREE=1`. For a persistent solution, users can 
-set `allowUnfree` in the Nixpkgs configuration.
-
-Fine-grained control is
-possible by defining `allowUnfreePredicate` function in config; it takes the
-`mkDerivation` parameter attrset and returns `true` for unfree packages that
-should be allowed.
diff --git a/doc/package-specific-notes.xml b/doc/package-specific-notes.xml
new file mode 100644
index 000000000000..6654e762fd27
--- /dev/null
+++ b/doc/package-specific-notes.xml
@@ -0,0 +1,66 @@
+<chapter xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xml:id="package-specific-notes">
+ <title>Package-specific notes</title>
+ <para>
+  This chapters includes some notes that apply to specific packages and should
+  answer some of the frequently asked questions.
+ </para>
+ <section xml:id="opengl">
+  <title>OpenGL</title>
+
+  <para>
+   Packages that use OpenGL have NixOS desktop as their primary target. The
+   current solution for loading the GPU-specific drivers is based on
+   <literal>libglvnd</literal> and looks for the driver implementation in
+   <literal>LD_LIBRARY_PATH</literal>. If you are using a non-NixOS
+   GNU/Linux/X11 desktop with free software video drivers, consider launching
+   OpenGL-dependent programs from Nixpkgs with Nixpkgs versions of
+   <literal>libglvnd</literal> and <literal>mesa_drivers</literal> in
+   <literal>LD_LIBRARY_PATH</literal>. For proprietary video drivers you might
+   have luck with also adding the corresponding video driver package.
+  </para>
+ </section>
+ <section xml:id="locales">
+  <title>Locales</title>
+
+  <para>
+   To allow simultaneous use of packages linked against different versions of
+   <literal>glibc</literal> with different locale archive formats Nixpkgs
+   patches <literal>glibc</literal> to rely on
+   <literal>LOCALE_ARCHIVE</literal> environment variable.
+  </para>
+
+  <para>
+   On non-NixOS distributions this variable is obviously not set. This can
+   cause regressions in language support or even crashes in some
+   Nixpkgs-provided programs. The simplest way to mitigate this problem is
+   exporting the <literal>LOCALE_ARCHIVE</literal> variable pointing to
+   <literal>${glibcLocales}/lib/locale/locale-archive</literal>. The drawback
+   (and the reason this is not the default) is the relatively large (a hundred
+   MiB) size of the full set of locales. It is possible to build a custom set
+   of locales by overriding parameters <literal>allLocales</literal> and
+   <literal>locales</literal> of the package.
+  </para>
+ </section>
+ <section xml:id="unfree-software">
+  <title>Unfree software</title>
+
+  <para>
+   All users of Nixpkgs are free software users, and many users (and
+   developers) of Nixpkgs want to limit and tightly control their exposure to
+   unfree software. At the same many users need (or want) to run some specific
+   pieces of proprietary software. Nixpkgs includes some expressions for unfree
+   software packages. By default unfree software cannot be installed and
+   doesn’t show up in searches. To allow installing unfree software in a
+   single Nix invocation one can export
+   <literal>NIXPKGS_ALLOW_UNFREE=1</literal>. For a persistent solution, users
+   can set <literal>allowUnfree</literal> in the Nixpkgs configuration.
+  </para>
+
+  <para>
+   Fine-grained control is possible by defining
+   <literal>allowUnfreePredicate</literal> function in config; it takes the
+   <literal>mkDerivation</literal> parameter attrset and returns
+   <literal>true</literal> for unfree packages that should be allowed.
+  </para>
+ </section>
+</chapter>
