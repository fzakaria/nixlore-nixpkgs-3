From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ocamlgraph: 1.8.5 -> 1.8.6
Date: Thu, 11 Jun 2015 17:39:50 +0000
Message-ID: <8293.patch.b1b2cbf7b4d0@nixpkgs.nixlore.dev>
In-Reply-To: <8293@nixpkgs.nixlore.dev>
References: <8293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8293/commits/b1b2cbf7b4d0ee6f2a0963232fc4340fa1e8ef36
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocamlgraph/default.nix          |  7 ++++---
 .../ocaml-modules/ocamlgraph/destdir.patch        | 15 ++++++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlgraph/default.nix b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
index c7427558314e..e25f072c3958 100644
--- a/pkgs/development/ocaml-modules/ocamlgraph/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
@@ -2,7 +2,7 @@
 
 let
   ocaml_version = (builtins.parseDrvName ocaml.name).version;
-  version = "1.8.5";
+  version = "1.8.6";
 in
 
 stdenv.mkDerivation {
@@ -10,7 +10,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://ocamlgraph.lri.fr/download/ocamlgraph-${version}.tar.gz";
-    sha256 = "0bxqxzd5sd7siz57vhzb8bmiz1ddhgdv49gcsmwwfmd16mj4cryi";
+    sha256 = "1vyvy9cazv1grh0xn0j47w8bnhw93jbn29cqv34k1r0px16yyxdx";
   };
 
   buildInputs = [ ocaml findlib ocamlPackages.lablgtk ocamlPackages.camlp4 ];
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   # * configure looked in the wrong path
   # * ocaml needs that directory and the stubs directory as -I flag
   postPatch = ''
-    sed -i 's@$(DESTDIR)$(OCAMLLIB)/ocamlgraph@$(DESTDIR)/lib/ocaml/${ocaml_version}/site-lib/ocamlgraph@' Makefile.in
+    sed -i 's@$(DESTDIR)$(OCAMLLIB)@$(DESTDIR)/lib/ocaml/${ocaml_version}/site-lib@' Makefile.in
     sed -i 's@$OCAMLLIB/lablgtk2@${ocamlPackages.lablgtk}/lib/ocaml/${ocaml_version}/site-lib/lablgtk2@' configure Makefile.in
     sed -i 's@+lablgtk2@${ocamlPackages.lablgtk}/lib/ocaml/${ocaml_version}/site-lib/lablgtk2 -I ${ocamlPackages.lablgtk}/lib/ocaml/${ocaml_version}/site-lib/stublibs@' configure Makefile.in editor/Makefile
   '';
@@ -32,6 +32,7 @@ stdenv.mkDerivation {
   buildPhase = ''
     make all
     make install-findlib
+    echo "breakhash2"
   '';
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/ocamlgraph/destdir.patch b/pkgs/development/ocaml-modules/ocamlgraph/destdir.patch
index 38fca1c491fa..1e35aa730b1e 100644
--- a/pkgs/development/ocaml-modules/ocamlgraph/destdir.patch
+++ b/pkgs/development/ocaml-modules/ocamlgraph/destdir.patch
@@ -1,6 +1,6 @@
-diff -Naur -x '*~' ocamlgraph-1.8.1/Makefile.in ocamlgraph-1.8.1-new//Makefile.in
---- ocamlgraph-1.8.1/Makefile.in	2011-10-17 09:57:03.000000000 -0430
-+++ ocamlgraph-1.8.1-new//Makefile.in	2011-11-24 13:01:22.626004819 -0430
+diff -rupN ocamlgraph-1.8.6.orig/Makefile.in ocamlgraph-1.8.6/Makefile.in
+--- ocamlgraph-1.8.6.orig/Makefile.in	2015-01-23 07:24:01.000000000 +0000
++++ ocamlgraph-1.8.6/Makefile.in	2015-06-26 18:34:03.478000000 +0000
 @@ -16,8 +16,8 @@
  ##########################################################################
  
@@ -11,3 +11,12 @@ diff -Naur -x '*~' ocamlgraph-1.8.1/Makefile.in ocamlgraph-1.8.1-new//Makefile.i
  exec_prefix=@exec_prefix@
  datarootdir=@datarootdir@
  BINDIR	=$(DESTDIR)@bindir@
+@@ -418,7 +418,7 @@ ifeq (@LABLGNOMECANVAS@,yes)
+ endif
+ 
+ ifdef DESTDIR
+-OCAMLFINDDEST := -destdir $(DESTDIR)
++OCAMLFINDDEST := -destdir $(DESTDIR)$(OCAMLLIB)
+ endif
+ 
+ install-findlib: META
