From: "Arseniy Seroka" <ars.seroka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add information about git-based pkgs
Date: Mon, 23 Feb 2015 17:15:34 +0000
Message-ID: <6539.patch.83434becf0f9@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539/commits/83434becf0f9aec303cc8947d87a25040af2ff9d
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/coding-conventions.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
index 61d373738f90..04adcdea1cb2 100644
--- a/doc/coding-conventions.xml
+++ b/doc/coding-conventions.xml
@@ -256,6 +256,12 @@ bound to the variable name <varname>e2fsprogs</varname> in
   a package named <literal>hello-svn</literal> by
   <command>nix-env</command>.</para></listitem>
 
+  <listitem><para>If package is fetched from git's commit then
+  the version part of the name <emphasis>must</emphasis> be the date of that 
+  (fetched) commit. The date must be in <literal>"YYYY-MM-DD"</literal> format.
+  Also add <literal>"git"</literal> to the name - e.g.,
+  <literal>"pkgname-git-2014-09-23"</literal>.</para></listitem>
+
   <listitem><para>Dashes in the package name should be preserved
   in new variable names, rather than converted to underscores
   (which was convention up to around 2013 and most names
