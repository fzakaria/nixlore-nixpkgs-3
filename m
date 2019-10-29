From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:49 +0000
Message-ID: <72244.patch.7dd3c4303a0f@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/7dd3c4303a0f6253cae6b8b2b30c8ae625177f5f
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../contributing-to-documentation.org         | 31 +++++++++++++++++++
 .../contributing-to-documentation.xml         | 30 ------------------
 2 files changed, 31 insertions(+), 30 deletions(-)
 create mode 100644 doc/contributing/contributing-to-documentation.org
 delete mode 100644 doc/contributing/contributing-to-documentation.xml

diff --git a/doc/contributing/contributing-to-documentation.org b/doc/contributing/contributing-to-documentation.org
new file mode 100644
index 000000000000..bb0afca7a3a6
--- /dev/null
+++ b/doc/contributing/contributing-to-documentation.org
@@ -0,0 +1,31 @@
+* Contributing to this documentation
+  :PROPERTIES:
+  :CUSTOM_ID: chap-contributing
+  :END:
+
+The DocBook sources of the Nixpkgs manual are in the =doc= subdirectory
+of the Nixpkgs repository.
+
+You can quickly check your edits with =make=:
+
+#+BEGIN_EXAMPLE
+  $ cd /path/to/nixpkgs/doc
+  $ nix-shell
+  [nix-shell]$ make
+#+END_EXAMPLE
+
+If you experience problems, run =make debug= to help understand the
+docbook errors.
+
+After making modifications to the manual, it's important to build it
+before committing. You can do that as follows:
+
+#+BEGIN_EXAMPLE
+  $ cd /path/to/nixpkgs/doc
+  $ nix-shell
+  [nix-shell]$ make clean
+  [nix-shell]$ nix-build .
+#+END_EXAMPLE
+
+If the build succeeds, the manual will be in
+=./result/share/doc/nixpkgs/manual.html=.
diff --git a/doc/contributing/contributing-to-documentation.xml b/doc/contributing/contributing-to-documentation.xml
deleted file mode 100644
index b0266043775f..000000000000
--- a/doc/contributing/contributing-to-documentation.xml
+++ /dev/null
@@ -1,30 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="chap-contributing">
- <title>Contributing to this documentation</title>
- <para>
-  The DocBook sources of the Nixpkgs manual are in the <filename
-xlink:href="https://github.com/NixOS/nixpkgs/tree/master/doc">doc</filename> subdirectory of the Nixpkgs repository.
- </para>
- <para>
-  You can quickly check your edits with <command>make</command>:
- </para>
-<screen>
-<prompt>$ </prompt>cd /path/to/nixpkgs/doc
-<prompt>$ </prompt>nix-shell
-<prompt>[nix-shell]$ </prompt>make
-</screen>
- <para>
-  If you experience problems, run <command>make debug</command> to help understand the docbook errors.
- </para>
- <para>
-  After making modifications to the manual, it's important to build it before committing. You can do that as follows:
-<screen>
-<prompt>$ </prompt>cd /path/to/nixpkgs/doc
-<prompt>$ </prompt>nix-shell
-<prompt>[nix-shell]$ </prompt>make clean
-<prompt>[nix-shell]$ </prompt>nix-build .
-</screen>
-  If the build succeeds, the manual will be in <filename>./result/share/doc/nixpkgs/manual.html</filename>.
- </para>
-</chapter>
