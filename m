From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:28 +0000
Message-ID: <72244.patch.53692490dc21@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/53692490dc2174906d4415064d2383de43afff3c
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/dlib.org | 26 ++++++++++++++++++++++++++
 doc/builders/packages/dlib.xml | 24 ------------------------
 2 files changed, 26 insertions(+), 24 deletions(-)
 create mode 100644 doc/builders/packages/dlib.org
 delete mode 100644 doc/builders/packages/dlib.xml

diff --git a/doc/builders/packages/dlib.org b/doc/builders/packages/dlib.org
new file mode 100644
index 000000000000..42da89b22bb0
--- /dev/null
+++ b/doc/builders/packages/dlib.org
@@ -0,0 +1,26 @@
+* DLib
+  :PROPERTIES:
+  :CUSTOM_ID: dlib
+  :END:
+
+[[http://dlib.net/][DLib]] is a modern, C++-based toolkit which provides
+several machine learning algorithms.
+
+** Compiling without AVX support
+   :PROPERTIES:
+   :CUSTOM_ID: compiling-without-avx-support
+   :END:
+
+Especially older CPUs don't support
+[[https://en.wikipedia.org/wiki/Advanced_Vector_Extensions][AVX]]
+(Advanced Vector Extensions) instructions that are used by DLib to
+optimize their algorithms.
+
+On the affected hardware errors like =Illegal instruction= will occur.
+In those cases AVX support needs to be disabled:
+
+#+BEGIN_EXAMPLE
+  self: super: {
+    dlib = super.dlib.override { avxSupport = false; };
+  }
+#+END_EXAMPLE
diff --git a/doc/builders/packages/dlib.xml b/doc/builders/packages/dlib.xml
deleted file mode 100644
index 5f768dd51b62..000000000000
--- a/doc/builders/packages/dlib.xml
+++ /dev/null
@@ -1,24 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="dlib">
- <title>DLib</title>
-
- <para>
-  <link xlink:href="http://dlib.net/">DLib</link> is a modern, C++-based toolkit which provides several machine learning algorithms.
- </para>
-
- <section xml:id="compiling-without-avx-support">
-  <title>Compiling without AVX support</title>
-
-  <para>
-   Especially older CPUs don't support <link xlink:href="https://en.wikipedia.org/wiki/Advanced_Vector_Extensions">AVX</link> (<abbrev>Advanced Vector Extensions</abbrev>) instructions that are used by DLib to optimize their algorithms.
-  </para>
-
-  <para>
-   On the affected hardware errors like <literal>Illegal instruction</literal> will occur. In those cases AVX support needs to be disabled:
-<programlisting>self: super: {
-  dlib = super.dlib.override { avxSupport = false; };
-}</programlisting>
-  </para>
- </section>
-</section>
