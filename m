From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:25 +0000
Message-ID: <72244.patch.4a1b33135f28@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/4a1b33135f2859835b3f9297649ba0c0e2ab36bf
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/fetchers.org |  88 ++++++++++++++++++++++++
 doc/builders/fetchers.xml | 139 --------------------------------------
 2 files changed, 88 insertions(+), 139 deletions(-)
 create mode 100644 doc/builders/fetchers.org
 delete mode 100644 doc/builders/fetchers.xml

diff --git a/doc/builders/fetchers.org b/doc/builders/fetchers.org
new file mode 100644
index 000000000000..b5d18560ed81
--- /dev/null
+++ b/doc/builders/fetchers.org
@@ -0,0 +1,88 @@
+* Fetchers
+  :PROPERTIES:
+  :CUSTOM_ID: chap-pkgs-fetchers
+  :END:
+
+When using Nix, you will frequently need to download source code and
+other files from the internet. Nixpkgs comes with a few helper functions
+that allow you to fetch fixed-output derivations in a structured way.
+
+The two fetcher primitives are =fetchurl= and =fetchzip=. Both of these
+have two required arguments, a URL and a hash. The hash is typically
+=sha256=, although many more hash algorithms are supported. Nixpkgs
+contributors are currently recommended to use =sha256=. This hash will
+be used by Nix to identify your source. A typical usage of fetchurl is
+provided below.
+
+#+BEGIN_EXAMPLE
+  { stdenv, fetchurl }:
+
+  stdenv.mkDerivation {
+    name = "hello";
+    src = fetchurl {
+      url = "http://www.example.org/hello.tar.gz";
+      sha256 = "1111111111111111111111111111111111111111111111111111";
+    };
+  }
+#+END_EXAMPLE
+
+The main difference between =fetchurl= and =fetchzip= is in how they
+store the contents. =fetchurl= will store the unaltered contents of the
+URL within the Nix store. =fetchzip= on the other hand will decompress
+the archive for you, making files and directories directly accessible in
+the future. =fetchzip= can only be used with archives. Despite the name,
+=fetchzip= is not limited to .zip files and can also be used with any
+tarball.
+
+=fetchpatch= works very similarly to =fetchurl= with the same arguments
+expected. It expects patch files as a source and and performs
+normalization on them before computing the checksum. For example it will
+remove comments or other unstable parts that are sometimes added by
+version control systems and can change over time.
+
+Other fetcher functions allow you to add source code directly from a VCS
+such as subversion or git. These are mostly straightforward names based
+on the name of the command used with the VCS system. Because they give
+you a working repository, they act most like =fetchzip=.
+
+- =fetchsvn= :: Used with Subversion. Expects =url= to a Subversion
+  directory, =rev=, and =sha256=.
+
+- =fetchgit= :: Used with Git. Expects =url= to a Git repo, =rev=, and
+  =sha256=. =rev= in this case can be full the git commit id (SHA1 hash)
+  or a tag name like =refs/tags/v1.0=.
+
+- =fetchfossil= :: Used with Fossil. Expects =url= to a Fossil archive,
+  =rev=, and =sha256=.
+
+- =fetchcvs= :: Used with CVS. Expects =cvsRoot=, =tag=, and =sha256=.
+
+- =fetchhg= :: Used with Mercurial. Expects =url=, =rev=, and =sha256=.
+
+A number of fetcher functions wrap part of =fetchurl= and =fetchzip=.
+They are mainly convenience functions intended for commonly used
+destinations of source code in Nixpkgs. These wrapper fetchers are
+listed below.
+
+- =fetchFromGitHub= :: =fetchFromGitHub= expects four arguments. =owner=
+  is a string corresponding to the GitHub user or organization that
+  controls this repository. =repo= corresponds to the name of the
+  software repository. These are located at the top of every GitHub HTML
+  page as =owner=/=repo=. =rev= corresponds to the Git commit hash or
+  tag (e.g =v1.0=) that will be downloaded from Git. Finally, =sha256=
+  corresponds to the hash of the extracted directory. Again, other hash
+  algorithms are also available but =sha256= is currently preferred.
+
+- =fetchFromGitLab= :: This is used with GitLab repositories. The
+  arguments expected are very similar to fetchFromGitHub above.
+
+- =fetchFromBitbucket= :: This is used with BitBucket repositories. The
+  arguments expected are very similar to fetchFromGitHub above.
+
+- =fetchFromSavannah= :: This is used with Savannah repositories. The
+  arguments expected are very similar to fetchFromGitHub above.
+
+- =fetchFromRepoOrCz= :: This is used with repo.or.cz repositories. The
+  arguments expected are very similar to fetchFromGitHub above.
+
+
diff --git a/doc/builders/fetchers.xml b/doc/builders/fetchers.xml
deleted file mode 100644
index ff3988334916..000000000000
--- a/doc/builders/fetchers.xml
+++ /dev/null
@@ -1,139 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         xml:id="chap-pkgs-fetchers">
- <title>Fetchers</title>
- <para>
-  When using Nix, you will frequently need to download source code and other files from the internet. Nixpkgs comes with a few helper functions that allow you to fetch fixed-output derivations in a structured way.
- </para>
- <para>
-  The two fetcher primitives are <function>fetchurl</function> and <function>fetchzip</function>. Both of these have two required arguments, a URL and a hash. The hash is typically <literal>sha256</literal>, although many more hash algorithms are supported. Nixpkgs contributors are currently recommended to use <literal>sha256</literal>. This hash will be used by Nix to identify your source. A typical usage of fetchurl is provided below.
- </para>
-<programlisting><![CDATA[
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation {
-  name = "hello";
-  src = fetchurl {
-    url = "http://www.example.org/hello.tar.gz";
-    sha256 = "1111111111111111111111111111111111111111111111111111";
-  };
-}
-]]></programlisting>
- <para>
-  The main difference between <function>fetchurl</function> and <function>fetchzip</function> is in how they store the contents. <function>fetchurl</function> will store the unaltered contents of the URL within the Nix store. <function>fetchzip</function> on the other hand will decompress the archive for you, making files and directories directly accessible in the future. <function>fetchzip</function> can only be used with archives. Despite the name, <function>fetchzip</function> is not limited to .zip files and can also be used with any tarball.
- </para>
- <para>
-  <function>fetchpatch</function> works very similarly to <function>fetchurl</function> with the same arguments expected. It expects patch files as a source and and performs normalization on them before computing the checksum. For example it will remove comments or other unstable parts that are sometimes added by version control systems and can change over time.
- </para>
- <para>
-  Other fetcher functions allow you to add source code directly from a VCS such as subversion or git. These are mostly straightforward names based on the name of the command used with the VCS system. Because they give you a working repository, they act most like <function>fetchzip</function>.
- </para>
- <variablelist>
-  <varlistentry>
-   <term>
-    <literal>fetchsvn</literal>
-   </term>
-   <listitem>
-    <para>
-     Used with Subversion. Expects <literal>url</literal> to a Subversion directory, <literal>rev</literal>, and <literal>sha256</literal>.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchgit</literal>
-   </term>
-   <listitem>
-    <para>
-     Used with Git. Expects <literal>url</literal> to a Git repo, <literal>rev</literal>, and <literal>sha256</literal>. <literal>rev</literal> in this case can be full the git commit id (SHA1 hash) or a tag name like <literal>refs/tags/v1.0</literal>.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchfossil</literal>
-   </term>
-   <listitem>
-    <para>
-     Used with Fossil. Expects <literal>url</literal> to a Fossil archive, <literal>rev</literal>, and <literal>sha256</literal>.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchcvs</literal>
-   </term>
-   <listitem>
-    <para>
-     Used with CVS. Expects <literal>cvsRoot</literal>, <literal>tag</literal>, and <literal>sha256</literal>.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchhg</literal>
-   </term>
-   <listitem>
-    <para>
-     Used with Mercurial. Expects <literal>url</literal>, <literal>rev</literal>, and <literal>sha256</literal>.
-    </para>
-   </listitem>
-  </varlistentry>
- </variablelist>
- <para>
-  A number of fetcher functions wrap part of <function>fetchurl</function> and <function>fetchzip</function>. They are mainly convenience functions intended for commonly used destinations of source code in Nixpkgs. These wrapper fetchers are listed below.
- </para>
- <variablelist>
-  <varlistentry>
-   <term>
-    <literal>fetchFromGitHub</literal>
-   </term>
-   <listitem>
-    <para>
-     <function>fetchFromGitHub</function> expects four arguments. <literal>owner</literal> is a string corresponding to the GitHub user or organization that controls this repository. <literal>repo</literal> corresponds to the name of the software repository. These are located at the top of every GitHub HTML page as <literal>owner</literal>/<literal>repo</literal>. <literal>rev</literal> corresponds to the Git commit hash or tag (e.g <literal>v1.0</literal>) that will be downloaded from Git. Finally, <literal>sha256</literal> corresponds to the hash of the extracted directory. Again, other hash algorithms are also available but <literal>sha256</literal> is currently preferred.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchFromGitLab</literal>
-   </term>
-   <listitem>
-    <para>
-     This is used with GitLab repositories. The arguments expected are very similar to fetchFromGitHub above.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchFromBitbucket</literal>
-   </term>
-   <listitem>
-    <para>
-     This is used with BitBucket repositories. The arguments expected are very similar to fetchFromGitHub above.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchFromSavannah</literal>
-   </term>
-   <listitem>
-    <para>
-     This is used with Savannah repositories. The arguments expected are very similar to fetchFromGitHub above.
-    </para>
-   </listitem>
-  </varlistentry>
-  <varlistentry>
-   <term>
-    <literal>fetchFromRepoOrCz</literal>
-   </term>
-   <listitem>
-    <para>
-     This is used with repo.or.cz repositories. The arguments expected are very similar to fetchFromGitHub above.
-    </para>
-   </listitem>
-  </varlistentry>
- </variablelist>
-</chapter>
