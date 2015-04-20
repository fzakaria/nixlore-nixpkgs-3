From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Reduce verbosity of packageOverride docs further
Date: Mon, 20 Apr 2015 15:59:05 +0000
Message-ID: <7484.patch.018062529aca@nixpkgs.nixlore.dev>
In-Reply-To: <7484@nixpkgs.nixlore.dev>
References: <7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7484/commits/018062529aca9b83a6b03db163d121a8bd25ce01
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packageconfig.xml | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/doc/packageconfig.xml b/doc/packageconfig.xml
index ec65fea6cc4c..44ce1974c6cf 100644
--- a/doc/packageconfig.xml
+++ b/doc/packageconfig.xml
@@ -67,16 +67,20 @@
 	<filename>lib/licenses.nix</filename> of the nix package tree.
     </para>
 
-<section><title>Modify packages via<literal>packageOverrides</literal></title>
+<section><title>Modify packages via <literal>packageOverrides</literal></title>
 
 <para>
-  <filename>~/.nixpkgs/config.nix</filename> enables the user to
-  override package names without creating a fork of Nixpkgs.  This is
-  accomplished by defining a function called
-  <varname>packageOverrides</varname>.  It is expected to take the set
-  of packages, usually called <varname>pkgs</varname>, and returns a
-  modified set of packages.  It is called when evaluating any nix
-  expression in the <varname>pkgs</varname> set.
+
+  You can define a function called <varname>packageOverrides</varname>
+  in your local <filename>~/.nixpkgs/config</filename> to overide nix
+  packages.  It must be a function that takes pkgs as an argument and
+  return modified set of packages.
+
+  <programlisting>{
+  packageOverrides = pkgs: rec {
+    foo = pkgs.foo.override { ... };
+  };
+}</programlisting>
 </para>
 </section>
 
