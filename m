From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Reduce verbosity of packageOverrides description.
Date: Mon, 20 Apr 2015 15:59:04 +0000
Message-ID: <7484.patch.20dadec2642c@nixpkgs.nixlore.dev>
In-Reply-To: <7484@nixpkgs.nixlore.dev>
References: <7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7484/commits/20dadec2642c9b449dffd26aac50687ffeaef243
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packageconfig.xml | 35 +++++++----------------------------
 1 file changed, 7 insertions(+), 28 deletions(-)

diff --git a/doc/packageconfig.xml b/doc/packageconfig.xml
index cebbd5bf7725..ec65fea6cc4c 100644
--- a/doc/packageconfig.xml
+++ b/doc/packageconfig.xml
@@ -4,8 +4,6 @@
 
 <title><filename>~/.nixpkgs/config.nix</filename>: global configuration</title>
 
-<section><title>Allow unfree software</title>
-
     <para>
       Nix packages can be configured to allow or deny certain options.
     </para>
@@ -68,37 +66,18 @@
 	A complete list of licenses can be found in the file
 	<filename>lib/licenses.nix</filename> of the nix package tree.
     </para>
-</section>
 
-<section><title>Overriding existing packages</title>
+<section><title>Modify packages via<literal>packageOverrides</literal></title>
 
 <para>
   <filename>~/.nixpkgs/config.nix</filename> enables the user to
-  override package names without creating a fork of the Nixpkgs.
-  This is accomplished by defining a function called
-  <varname>packageOverrides</varname>.  It takes the set of
-  packages, usually called <varname>pkgs</varname>, and returns a
-  modified set of packages.
-</para>
-<para>
-  Here is an example.  Say we want to install
-  <varname>xbmc</varname> but we want to use another Python
-  version when running <varname>xbmc</varname>.
-
-<programlisting>
-packageOverrides = pkgs: rec {
-  xbmc = pkgs.xbmc.override {
-    python = pkgs.python26;
-  };
-};
-</programlisting>
-
-  Further information is available at the <command
-  xlink:href="https://nixos.org/wiki/Nix_Modifying_Packages">Nix
-  wiki</command>
-
+  override package names without creating a fork of Nixpkgs.  This is
+  accomplished by defining a function called
+  <varname>packageOverrides</varname>.  It is expected to take the set
+  of packages, usually called <varname>pkgs</varname>, and returns a
+  modified set of packages.  It is called when evaluating any nix
+  expression in the <varname>pkgs</varname> set.
 </para>
-
 </section>
 
 </chapter>
