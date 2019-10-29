From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:46 +0000
Message-ID: <72244.patch.bafd832b3aaf@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/bafd832b3aaf472326cf28504a7ed54e59836ddb
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/special/mkshell.org | 23 +++++++++++++++++++++++
 doc/builders/special/mkshell.xml | 24 ------------------------
 2 files changed, 23 insertions(+), 24 deletions(-)
 create mode 100644 doc/builders/special/mkshell.org
 delete mode 100644 doc/builders/special/mkshell.xml

diff --git a/doc/builders/special/mkshell.org b/doc/builders/special/mkshell.org
new file mode 100644
index 000000000000..be878ee52feb
--- /dev/null
+++ b/doc/builders/special/mkshell.org
@@ -0,0 +1,23 @@
+* pkgs.mkShell
+  :PROPERTIES:
+  :CUSTOM_ID: sec-pkgs-mkShell
+  :END:
+
+=pkgs.mkShell= is a special kind of derivation that is only useful when
+using it combined with =nix-shell=. It will in fact fail to instantiate
+when invoked with =nix-build=.
+
+** Usage
+   :PROPERTIES:
+   :CUSTOM_ID: sec-pkgs-mkShell-usage
+   :END:
+
+#+BEGIN_EXAMPLE
+  { pkgs ? import <nixpkgs> {} }:
+  pkgs.mkShell {
+    # this will make all the build inputs from hello and gnutar
+    # available to the shell environment
+    inputsFrom = with pkgs; [ hello gnutar ];
+    buildInputs = [ pkgs.gnumake ];
+  }
+#+END_EXAMPLE
diff --git a/doc/builders/special/mkshell.xml b/doc/builders/special/mkshell.xml
deleted file mode 100644
index cef65d06b882..000000000000
--- a/doc/builders/special/mkshell.xml
+++ /dev/null
@@ -1,24 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-pkgs-mkShell">
- <title>pkgs.mkShell</title>
-
- <para>
-  <function>pkgs.mkShell</function> is a special kind of derivation that is only useful when using it combined with <command>nix-shell</command>. It will in fact fail to instantiate when invoked with <command>nix-build</command>.
- </para>
-
- <section xml:id="sec-pkgs-mkShell-usage">
-  <title>Usage</title>
-
-<programlisting><![CDATA[
-{ pkgs ? import <nixpkgs> {} }:
-pkgs.mkShell {
-  # this will make all the build inputs from hello and gnutar
-  # available to the shell environment
-  inputsFrom = with pkgs; [ hello gnutar ];
-  buildInputs = [ pkgs.gnumake ];
-}
-]]></programlisting>
- </section>
-</section>
