From: "Alex Berg" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Improve overrideDerivation docs.
Date: Mon, 11 Jul 2016 20:55:10 +0000
Message-ID: <16867.patch.3d1d50945bc1@nixpkgs.nixlore.dev>
In-Reply-To: <16867@nixpkgs.nixlore.dev>
References: <16867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16867/commits/3d1d50945bc1c4817830d8df309719a3041f6133
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explain how antiquotation in a package's attribute behaves when overriding the package.
---
 doc/functions.xml | 50 +++++++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index 73b178b061f9..ddd6769559cb 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -89,27 +89,27 @@ in ...</programlisting>
   <title>&lt;pkg&gt;.overrideDerivation</title>
 
   <warning>
-    <para>Do not use this function in Nixpkgs. Because it breaks
-    package abstraction and doesn’t provide error checking for
-    function arguments, it is only intended for ad-hoc customisation
-    (such as in <filename>~/.nixpkgs/config.nix</filename>).
-   </para>
-
-   <para>
-    Additionally, <varname>overrideDerivation</varname> forces an evaluation
-    of the Derivation which can be quite a performance penalty if there are many
-    overrides used.
+    <para>Do not use this function in Nixpkgs as it evaluates a Derivation
+    before modifying it, which breaks package abstraction and removes
+    error-checking of function arguments. In addition, this
+    evaluation-per-function application incurs a performance penalty,
+    which can become a problem if many overrides are used.
+    It is only intended for ad-hoc customisation, such as in
+    <filename>~/.nixpkgs/config.nix</filename>.
    </para>
   </warning>
 
   <para>
-    The function <varname>overrideDerivation</varname> is usually available for all the
-    derivations in the nixpkgs expression (<varname>pkgs</varname>).
+    The function <varname>overrideDerivation</varname> creates a new derivation
+    based on an existing one by overriding the original's attributes with
+    the attribute set produced by the specified function.
+    This function is available on all
+    derivations defined using the <varname>makeOverridable<varname> function.
+    Most standard derivation-producing functions, such as
+    <varname>stdenv.mkDerivation</varname>, are defined using this
+    function, which means most packages in the nixpkgs expression,
+    <varname>pkgs</varname>, have this function.
   </para> 
-  <para>
-    It is used to create a new derivation by overriding the attributes of
-    the original derivation according to the given function.
-  </para>
 
   <para>
     Example usage:
@@ -125,15 +125,27 @@ in ...</programlisting>
   </para>
 
   <para>
-    In the above example, the name, src and patches of the derivation
-    will be overridden, while all other attributes will be retained from the
-    original derivation.
+    In the above example, the <varname>name</varname>, <varname>src</varname>,
+    and <varname>patches</varname> of the derivation will be overridden, while
+    all other attributes will be retained from the original derivation.
   </para>
 
   <para>
     The argument <varname>oldAttrs</varname> is used to refer to the attribute set of
     the original derivation.
   </para>
+  
+  <para>
+    If a package's attributes use antiquotation, like <varname>name</varname> in
+    <varname>url = "mirror://gnu/hello/${name}.tar.gz";</varname>,
+    the attribute's value is evaluated to
+    <varname>"mirror://gnu/hello/hello-2.10.tar.gz</varname> *before* it is
+    overridden by the <varname>overrideDerivation</varname> function. This means
+    that overriding the <varname>name</varname> attribute, in this example,
+    *will not* change the value of the <varname>url</varname> attribute.
+    Instead, we need to override both the <varname>name</varname> *and*
+    <varname>url</varname> attributes.
+  </para>
 
 </section>
 
