From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:39 +0000
Message-ID: <72244.patch.ecb209b6e69d@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/ecb209b6e69d1051dc48e5ddbbcabef1fc1ad158
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/shell-helpers.org | 20 ++++++++++++++++++++
 doc/builders/packages/shell-helpers.xml | 25 -------------------------
 2 files changed, 20 insertions(+), 25 deletions(-)
 create mode 100644 doc/builders/packages/shell-helpers.org
 delete mode 100644 doc/builders/packages/shell-helpers.xml

diff --git a/doc/builders/packages/shell-helpers.org b/doc/builders/packages/shell-helpers.org
new file mode 100644
index 000000000000..c0a2023d3657
--- /dev/null
+++ b/doc/builders/packages/shell-helpers.org
@@ -0,0 +1,20 @@
+* Interactive shell helpers
+  :PROPERTIES:
+  :CUSTOM_ID: sec-shell-helpers
+  :END:
+
+Some packages provide the shell integration to be more useful. But
+unlike other systems, nix doesn't have a standard share directory
+location. This is why a bunch =PACKAGE-share= scripts are shipped that
+print the location of the corresponding shared folder. Current list of
+such packages is as following:
+
+- =autojump=: =autojump-share=
+
+- =fzf=: =fzf-share=
+
+E.g. =autojump= can then used in the .bashrc like this:
+
+#+BEGIN_EXAMPLE
+    source "$(autojump-share)/autojump.bash"
+#+END_EXAMPLE
diff --git a/doc/builders/packages/shell-helpers.xml b/doc/builders/packages/shell-helpers.xml
deleted file mode 100644
index cb70d527d67b..000000000000
--- a/doc/builders/packages/shell-helpers.xml
+++ /dev/null
@@ -1,25 +0,0 @@
-<section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="sec-shell-helpers">
- <title>Interactive shell helpers</title>
-
- <para>
-  Some packages provide the shell integration to be more useful. But unlike other systems, nix doesn't have a standard share directory location. This is why a bunch <command>PACKAGE-share</command> scripts are shipped that print the location of the corresponding shared folder. Current list of such packages is as following:
-  <itemizedlist>
-   <listitem>
-    <para>
-     <literal>autojump</literal>: <command>autojump-share</command>
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     <literal>fzf</literal>: <command>fzf-share</command>
-    </para>
-   </listitem>
-  </itemizedlist>
-  E.g. <literal>autojump</literal> can then used in the .bashrc like this:
-<screen>
-  source "$(autojump-share)/autojump.bash"
-</screen>
- </para>
-</section>
