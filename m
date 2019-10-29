From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:36 +0000
Message-ID: <72244.patch.77e904ee1301@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/77e904ee1301d044ea7f81c634a51345815ce93e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/locales.org | 18 ++++++++++++++++++
 doc/builders/packages/locales.xml | 13 -------------
 2 files changed, 18 insertions(+), 13 deletions(-)
 create mode 100644 doc/builders/packages/locales.org
 delete mode 100644 doc/builders/packages/locales.xml

diff --git a/doc/builders/packages/locales.org b/doc/builders/packages/locales.org
new file mode 100644
index 000000000000..f61794e8b9a7
--- /dev/null
+++ b/doc/builders/packages/locales.org
@@ -0,0 +1,18 @@
+* Locales
+  :PROPERTIES:
+  :CUSTOM_ID: locales
+  :END:
+
+To allow simultaneous use of packages linked against different versions
+of =glibc= with different locale archive formats Nixpkgs patches =glibc=
+to rely on =LOCALE_ARCHIVE= environment variable.
+
+On non-NixOS distributions this variable is obviously not set. This can
+cause regressions in language support or even crashes in some
+Nixpkgs-provided programs. The simplest way to mitigate this problem is
+exporting the =LOCALE_ARCHIVE= variable pointing to
+=${glibcLocales}/lib/locale/locale-archive=. The drawback (and the
+reason this is not the default) is the relatively large (a hundred MiB)
+size of the full set of locales. It is possible to build a custom set of
+locales by overriding parameters =allLocales= and =locales= of the
+package.
diff --git a/doc/builders/packages/locales.xml b/doc/builders/packages/locales.xml
deleted file mode 100644
index 44fdef034e77..000000000000
--- a/doc/builders/packages/locales.xml
+++ /dev/null
@@ -1,13 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="locales">
- <title>Locales</title>
-
- <para>
-  To allow simultaneous use of packages linked against different versions of <literal>glibc</literal> with different locale archive formats Nixpkgs patches <literal>glibc</literal> to rely on <literal>LOCALE_ARCHIVE</literal> environment variable.
- </para>
-
- <para>
-  On non-NixOS distributions this variable is obviously not set. This can cause regressions in language support or even crashes in some Nixpkgs-provided programs. The simplest way to mitigate this problem is exporting the <literal>LOCALE_ARCHIVE</literal> variable pointing to <literal>${glibcLocales}/lib/locale/locale-archive</literal>. The drawback (and the reason this is not the default) is the relatively large (a hundred MiB) size of the full set of locales. It is possible to build a custom set of locales by overriding parameters <literal>allLocales</literal> and <literal>locales</literal> of the package.
- </para>
-</section>
