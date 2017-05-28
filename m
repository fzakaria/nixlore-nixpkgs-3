From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs doc: version convention for pre-releases
Date: Sun, 28 May 2017 09:52:55 +0000
Message-ID: <26173.patch.8cc02b4ed635@nixpkgs.nixlore.dev>
In-Reply-To: <26173@nixpkgs.nixlore.dev>
References: <26173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26173/commits/8cc02b4ed63508b4a5955569c48bb363f943be3b
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This closes #26108.
---
 doc/coding-conventions.xml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
index f89437af445c..19be4fee7d4a 100644
--- a/doc/coding-conventions.xml
+++ b/doc/coding-conventions.xml
@@ -254,10 +254,13 @@ bound to the variable name <varname>e2fsprogs</varname> in
   dash) — e.g., <literal>"hello-0.3.1rc2"</literal>.</para></listitem>
 
   <listitem><para>If a package is not a release but a commit from a repository, then
-  the version part of the name <emphasis>must</emphasis> be the date of that 
+  the version part of the name should be the date of that 
   (fetched) commit. The date must be in <literal>"YYYY-MM-DD"</literal> format.
-  Also append <literal>"unstable"</literal> to the name - e.g.,
-  <literal>"pkgname-unstable-2014-09-23"</literal>.</para></listitem>
+  Also append <literal>"unstable"</literal> to the name — e.g.,
+  <literal>"pkgname-unstable-2014-09-23"</literal>.
+  If the package is a pre-release snapshot, the version can reflect this instead
+  but should still contain the date — e.g.,
+  <literal>"pkgname-1.0pre-2014-09-23"</literal>.</para></listitem>
 
   <listitem><para>Dashes in the package name should be preserved
   in new variable names, rather than converted to underscores
