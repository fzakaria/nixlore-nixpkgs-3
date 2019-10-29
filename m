From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:47 +0000
Message-ID: <72244.patch.95c6002b696b@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/95c6002b696b712cf0b5402632da0a27cc4fcbd8
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/trivial-builders.org | 70 ++++++++++++++++++++++++++++
 doc/builders/trivial-builders.xml | 77 -------------------------------
 2 files changed, 70 insertions(+), 77 deletions(-)
 create mode 100644 doc/builders/trivial-builders.org
 delete mode 100644 doc/builders/trivial-builders.xml

diff --git a/doc/builders/trivial-builders.org b/doc/builders/trivial-builders.org
new file mode 100644
index 000000000000..c9cce4b3b901
--- /dev/null
+++ b/doc/builders/trivial-builders.org
@@ -0,0 +1,70 @@
+* Trivial builders
+  :PROPERTIES:
+  :CUSTOM_ID: chap-trivial-builders
+  :END:
+
+Nixpkgs provides a couple of functions that help with building
+derivations. The most important one, =stdenv.mkDerivation=, has already
+been documented above. The following functions wrap
+=stdenv.mkDerivation=, making it easier to use in certain cases.
+
+- =runCommand= :: This takes three arguments, =name=, =env=, and
+  =buildCommand=. =name= is just the name that Nix will append to the
+  store path in the same way that =stdenv.mkDerivation= uses its =name=
+  attribute. =env= is an attribute set specifying environment variables
+  that will be set for this derivation. These attributes are then passed
+  to the wrapped =stdenv.mkDerivation=. =buildCommand= specifies the
+  commands that will be run to create this derivation. Note that you
+  will need to create =$out= for Nix to register the command as
+  successful.
+
+  An example of using =runCommand= is provided below.
+
+  #+BEGIN_EXAMPLE
+    (import <nixpkgs> {}).runCommand "my-example" {} ''
+      echo My example command is running
+
+      mkdir $out
+
+      echo I can write data to the Nix store > $out/message
+
+      echo I can also run basic commands like:
+
+      echo ls
+      ls
+
+      echo whoami
+      whoami
+
+      echo date
+      date
+    ''
+  #+END_EXAMPLE
+
+- =runCommandCC= :: This works just like =runCommand=. The only
+  difference is that it also provides a C compiler in =buildCommand='s
+  environment. To minimize your dependencies, you should only use this
+  if you are sure you will need a C compiler as part of running your
+  command.
+
+- =writeTextFile=, =writeText=, =writeTextDir=, =writeScript=,
+  =writeScriptBin= :: These functions write =text= to the Nix store.
+  This is useful for creating scripts from Nix expressions.
+  =writeTextFile= takes an attribute set and expects two arguments,
+  =name= and =text=. =name= corresponds to the name used in the Nix
+  store path. =text= will be the contents of the file. You can also set
+  =executable= to true to make this file have the executable bit set.
+
+  Many more commands wrap =writeTextFile= including =writeText=,
+  =writeTextDir=, =writeScript=, and =writeScriptBin=. These are
+  convenience functions over =writeTextFile=.
+
+- =symlinkJoin= :: This can be used to put many derivations into the
+  same directory structure. It works by creating a new derivation and
+  adding symlinks to each of the paths listed. It expects two arguments,
+  =name=, and =paths=. =name= is the name used in the Nix store path for
+  the created derivation. =paths= is a list of paths that will be
+  symlinked. These paths can be to Nix store derivations or any other
+  subdirectory contained within.
+
+
diff --git a/doc/builders/trivial-builders.xml b/doc/builders/trivial-builders.xml
deleted file mode 100644
index df0e38da1aa2..000000000000
--- a/doc/builders/trivial-builders.xml
+++ /dev/null
@@ -1,77 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="chap-trivial-builders">
- <title>Trivial builders</title>
- <para>
-  Nixpkgs provides a couple of functions that help with building derivations. The most important one, <function>stdenv.mkDerivation</function>, has already been documented above. The following functions wrap <function>stdenv.mkDerivation</function>, making it easier to use in certain cases.
- </para>
- <variablelist>
-  <varlistentry>
-   <term>
-    <literal>runCommand</literal>
-   </term>
-   <listitem>
-    <para>
-     This takes three arguments, <literal>name</literal>, <literal>env</literal>, and <literal>buildCommand</literal>. <literal>name</literal> is just the name that Nix will append to the store path in the same way that <literal>stdenv.mkDerivation</literal> uses its <literal>name</literal> attribute. <literal>env</literal> is an attribute set specifying environment variables that will be set for this derivation. These attributes are then passed to the wrapped <literal>stdenv.mkDerivation</literal>. <literal>buildCommand</literal> specifies the commands that will be run to create this derivation. Note that you will need to create <literal>$out</literal> for Nix to register the command as successful.
-    </para>
-    <para>
-     An example of using <literal>runCommand</literal> is provided below.
-    </para>
-<programlisting>
-(import &lt;nixpkgs&gt; {}).runCommand "my-example" {} ''
-  echo My example command is running
-
-  mkdir $out
-
-  echo I can write data to the Nix store > $out/message
-
-  echo I can also run basic commands like:
-
-  echo ls
-  ls
-
-  echo whoami
-  whoami
-
-  echo date
-  date
-''
-</programlisting>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>runCommandCC</literal>
-   </term>
-   <listitem>
-    <para>
-     This works just like <literal>runCommand</literal>. The only difference is that it also provides a C compiler in <literal>buildCommand</literal>’s environment. To minimize your dependencies, you should only use this if you are sure you will need a C compiler as part of running your command.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>writeTextFile</literal>, <literal>writeText</literal>, <literal>writeTextDir</literal>, <literal>writeScript</literal>, <literal>writeScriptBin</literal>
-   </term>
-   <listitem>
-    <para>
-     These functions write <literal>text</literal> to the Nix store. This is useful for creating scripts from Nix expressions. <literal>writeTextFile</literal> takes an attribute set and expects two arguments, <literal>name</literal> and <literal>text</literal>. <literal>name</literal> corresponds to the name used in the Nix store path. <literal>text</literal> will be the contents of the file. You can also set <literal>executable</literal> to true to make this file have the executable bit set.
-    </para>
-    <para>
-     Many more commands wrap <literal>writeTextFile</literal> including <literal>writeText</literal>, <literal>writeTextDir</literal>, <literal>writeScript</literal>, and <literal>writeScriptBin</literal>. These are convenience functions over <literal>writeTextFile</literal>.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>symlinkJoin</literal>
-   </term>
-   <listitem>
-    <para>
-     This can be used to put many derivations into the same directory structure. It works by creating a new derivation and adding symlinks to each of the paths listed. It expects two arguments, <literal>name</literal>, and <literal>paths</literal>. <literal>name</literal> is the name used in the Nix store path for the created derivation. <literal>paths</literal> is a list of paths that will be symlinked. These paths can be to Nix store derivations or any other subdirectory contained within.
-    </para>
-   </listitem>
-  </varlistentry>
- </variablelist>
-</chapter>
