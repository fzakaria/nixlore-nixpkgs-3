From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] manual: rename to users and contributors manual, add some user notes that should be there but don't fit in any chapter
Date: Wed, 01 May 2019 22:36:33 +0000
Message-ID: <60682.patch.8247216370de@nixpkgs.nixlore.dev>
In-Reply-To: <60682@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682/commits/8247216370de8aae3f918613ec011a29c0da1cca
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/manual.xml                        |  3 +-
 doc/package-specific-notes.chapter.md | 52 +++++++++++++++++++++++++++
 2 files changed, 54 insertions(+), 1 deletion(-)
 create mode 100644 doc/package-specific-notes.chapter.md

diff --git a/doc/manual.xml b/doc/manual.xml
index f31897aed039..ec6cf9153f76 100644
--- a/doc/manual.xml
+++ b/doc/manual.xml
@@ -1,12 +1,13 @@
 <book xmlns="http://docbook.org/ns/docbook"
       xmlns:xi="http://www.w3.org/2001/XInclude">
  <info>
-  <title>Nixpkgs Contributors Guide</title>
+  <title>Nixpkgs Users and Contributors Guide</title>
   <subtitle>Version <xi:include href=".version" parse="text" />
   </subtitle>
  </info>
  <xi:include href="introduction.chapter.xml" />
  <xi:include href="quick-start.xml" />
+ <xi:include href="package-specific-notes.chapter.xml" />
  <xi:include href="stdenv.xml" />
  <xi:include href="multiple-output.xml" />
  <xi:include href="cross-compilation.xml" />
diff --git a/doc/package-specific-notes.chapter.md b/doc/package-specific-notes.chapter.md
new file mode 100644
index 000000000000..d4d89faf4b90
--- /dev/null
+++ b/doc/package-specific-notes.chapter.md
@@ -0,0 +1,52 @@
+---
+title: Package-specific notes
+author: Michael Raskin
+date: 2019-05-01
+---
+
+# Package-specific notes
+
+This chapters includes some notes that apply to specific packages and should
+answer some of the frequently asked questions.
+
+## OpenGL
+
+Packages that use OpenGL have NixOS desktop as their primary target. The
+current solution for loading the GPU-specific drivers is based on `libglvnd`
+and looks for the driver implementation in `LD_LIBRARY_PATH`. If you are using
+a non-NixOS GNU/Linux/X11 desktop with free software video drivers, consider
+launching OpenGL-dependent programs from Nixpkgs with Nixpkgs versions of
+`libglvnd` and `mesa_drivers` in `LD_LIBRARY_PATH`. For proprietary video
+drivers you might have luck with also adding the corresponding video driver
+package.
+
+## Locales
+
+To allow simultaneous use of packages linked against different versions of
+`glibc` with different locale archive formats Nixpkgs patches `glibc` to rely
+on `LOCALE_ARCHIVE` environment variable.
+
+On non-NixOS distributions this variable is obviously not set. This can cause
+regressions in language support or even crashes in some Nixpkgs-provided
+programs. The simplest way to mitigate this problem is exporting the
+`LOCALE_ARCHIVE` variable pointing to
+`${glibcLocales}/lib/locale/locale-archive`. The drawback (and the reason this
+is not the default) is the relatively large (a hundred MiB) size of the full
+set of locales. It is possible to build a custom set of locales by overriding
+parameters `allLocales` and `locales` of the package.
+
+## Unfree software
+
+All users of Nixpkgs are free software users, and many users (and developers)
+of Nixpkgs want to limit and tightly control their exposure to unfree
+software. At the same many users need (or want) to run some specific pieces of
+proprietary software. Nixpkgs includes some expressions for unfree software
+packages. By default unfree software cannot be installed and doesn't show up
+in searches. To allow installing unfree software in a single Nix invocation
+one can export `NIXPKGS_ALLOW_UNFREE=1`. For a persistent solution, users can 
+set `allowUnfree` in the Nixpkgs configuration.
+
+Fine-grained control is
+possible by defining `allowUnfreePredicate` function in config; it takes the
+`mkDerivation` parameter attrset and returns `true` for unfree packages that
+should be allowed.
