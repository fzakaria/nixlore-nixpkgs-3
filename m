From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:59 +0000
Message-ID: <72244.patch.6a1be499afcc@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/6a1be499afccbc7ef77ce1911879c4193debd8a2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/nix-gitignore.org | 74 +++++++++++++++++++++++++++++++++
 doc/functions/nix-gitignore.xml | 70 -------------------------------
 2 files changed, 74 insertions(+), 70 deletions(-)
 create mode 100644 doc/functions/nix-gitignore.org
 delete mode 100644 doc/functions/nix-gitignore.xml

diff --git a/doc/functions/nix-gitignore.org b/doc/functions/nix-gitignore.org
new file mode 100644
index 000000000000..5c9870c85d73
--- /dev/null
+++ b/doc/functions/nix-gitignore.org
@@ -0,0 +1,74 @@
+* pkgs.nix-gitignore
+  :PROPERTIES:
+  :CUSTOM_ID: sec-pkgs-nix-gitignore
+  :END:
+
+=pkgs.nix-gitignore= is a function that acts similarly to
+=builtins.filterSource= but also allows filtering with the help of the
+gitignore format.
+
+** Usage
+   :PROPERTIES:
+   :CUSTOM_ID: sec-pkgs-nix-gitignore-usage
+   :END:
+
+=pkgs.nix-gitignore= exports a number of functions, but you'll most
+likely need either =gitignoreSource= or =gitignoreSourcePure=. As their
+first argument, they both accept either 1. a file with gitignore lines
+or 2. a string with gitignore lines, or 3. a list of either of the two.
+They will be concatenated into a single big string.
+
+#+BEGIN_EXAMPLE
+  { pkgs ? import <nixpkgs> {} }:
+
+   nix-gitignore.gitignoreSource [] ./source
+       # Simplest version
+
+   nix-gitignore.gitignoreSource "supplemental-ignores\n" ./source
+       # This one reads the ./source/.gitignore and concats the auxiliary ignores
+
+   nix-gitignore.gitignoreSourcePure "ignore-this\nignore-that\n" ./source
+       # Use this string as gitignore, don't read ./source/.gitignore.
+
+   nix-gitignore.gitignoreSourcePure ["ignore-this\nignore-that\n", ~/.gitignore] ./source
+       # It also accepts a list (of strings and paths) that will be concatenated
+       # once the paths are turned to strings via readFile.
+    
+#+END_EXAMPLE
+
+These functions are derived from the =Filter= functions by setting the
+first filter argument to =(_: _: true)=:
+
+#+BEGIN_EXAMPLE
+  gitignoreSourcePure = gitignoreFilterSourcePure (_: _: true);
+  gitignoreSource = gitignoreFilterSource (_: _: true);
+    
+#+END_EXAMPLE
+
+Those filter functions accept the same arguments the
+=builtins.filterSource= function would pass to its filters, thus
+=fn: gitignoreFilterSourcePure fn ""= should be extensionally equivalent
+to =filterSource=. The file is blacklisted iff it's blacklisted by
+either your filter or the gitignoreFilter.
+
+If you want to make your own filter from scratch, you may use
+
+#+BEGIN_EXAMPLE
+  gitignoreFilter = ign: root: filterPattern (gitignoreToPatterns ign) root;
+    
+#+END_EXAMPLE
+
+** gitignore files in subdirectories
+   :PROPERTIES:
+   :CUSTOM_ID: sec-pkgs-nix-gitignore-usage-recursive
+   :END:
+
+If you wish to use a filter that would search for .gitignore files in
+subdirectories, just like git does by default, use this function:
+
+#+BEGIN_EXAMPLE
+  gitignoreFilterRecursiveSource = filter: patterns: root:
+  # OR
+  gitignoreRecursiveSource = gitignoreFilterSourcePure (_: _: true);
+    
+#+END_EXAMPLE
diff --git a/doc/functions/nix-gitignore.xml b/doc/functions/nix-gitignore.xml
deleted file mode 100644
index 37a82b196ccf..000000000000
--- a/doc/functions/nix-gitignore.xml
+++ /dev/null
@@ -1,70 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="sec-pkgs-nix-gitignore">
- <title>pkgs.nix-gitignore</title>
-
- <para>
-  <function>pkgs.nix-gitignore</function> is a function that acts similarly to <literal>builtins.filterSource</literal> but also allows filtering with the help of the gitignore format.
- </para>
-
- <section xml:id="sec-pkgs-nix-gitignore-usage">
-  <title>Usage</title>
-
-  <para>
-   <literal>pkgs.nix-gitignore</literal> exports a number of functions, but you'll most likely need either <literal>gitignoreSource</literal> or <literal>gitignoreSourcePure</literal>. As their first argument, they both accept either 1. a file with gitignore lines or 2. a string with gitignore lines, or 3. a list of either of the two. They will be concatenated into a single big string.
-  </para>
-
-<programlisting><![CDATA[
-{ pkgs ? import <nixpkgs> {} }:
-
- nix-gitignore.gitignoreSource [] ./source
-     # Simplest version
-
- nix-gitignore.gitignoreSource "supplemental-ignores\n" ./source
-     # This one reads the ./source/.gitignore and concats the auxiliary ignores
-
- nix-gitignore.gitignoreSourcePure "ignore-this\nignore-that\n" ./source
-     # Use this string as gitignore, don't read ./source/.gitignore.
-
- nix-gitignore.gitignoreSourcePure ["ignore-this\nignore-that\n", ~/.gitignore] ./source
-     # It also accepts a list (of strings and paths) that will be concatenated
-     # once the paths are turned to strings via readFile.
-  ]]></programlisting>
-
-  <para>
-   These functions are derived from the <literal>Filter</literal> functions by setting the first filter argument to <literal>(_: _: true)</literal>:
-  </para>
-
-<programlisting><![CDATA[
-gitignoreSourcePure = gitignoreFilterSourcePure (_: _: true);
-gitignoreSource = gitignoreFilterSource (_: _: true);
-  ]]></programlisting>
-
-  <para>
-   Those filter functions accept the same arguments the <literal>builtins.filterSource</literal> function would pass to its filters, thus <literal>fn: gitignoreFilterSourcePure fn ""</literal> should be extensionally equivalent to <literal>filterSource</literal>. The file is blacklisted iff it's blacklisted by either your filter or the gitignoreFilter.
-  </para>
-
-  <para>
-   If you want to make your own filter from scratch, you may use
-  </para>
-
-<programlisting><![CDATA[
-gitignoreFilter = ign: root: filterPattern (gitignoreToPatterns ign) root;
-  ]]></programlisting>
- </section>
-
- <section xml:id="sec-pkgs-nix-gitignore-usage-recursive">
-  <title>gitignore files in subdirectories</title>
-
-  <para>
-   If you wish to use a filter that would search for .gitignore files in subdirectories, just like git does by default, use this function:
-  </para>
-
-<programlisting><![CDATA[
-gitignoreFilterRecursiveSource = filter: patterns: root:
-# OR
-gitignoreRecursiveSource = gitignoreFilterSourcePure (_: _: true);
-  ]]></programlisting>
- </section>
-</section>
