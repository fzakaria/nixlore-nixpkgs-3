From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Made ulex 4.02.1 safe
Date: Thu, 11 Jun 2015 17:33:11 +0000
Message-ID: <8292.patch.062f9d04f9ae@nixpkgs.nixlore.dev>
In-Reply-To: <8292@nixpkgs.nixlore.dev>
References: <8292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8292/commits/062f9d04f9ae0e73cf13b813d623629b29632a61
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ulex/camlp4.patch           | 20 +++++++++++++++++++
 .../ocaml-modules/ulex/default.nix            |  6 ++++--
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/ulex/camlp4.patch

diff --git a/pkgs/development/ocaml-modules/ulex/camlp4.patch b/pkgs/development/ocaml-modules/ulex/camlp4.patch
new file mode 100644
index 000000000000..7b729fbc352c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ulex/camlp4.patch
@@ -0,0 +1,20 @@
+diff -rupN ulex-1.1.orig/Makefile ulex-1.1/Makefile
+--- ulex-1.1.orig/Makefile	2015-06-10 21:31:17.605000000 +0200
++++ ulex-1.1/Makefile	2015-06-10 21:33:57.077000000 +0200
+@@ -2,7 +2,7 @@ VERSION=1.1
+ # Don't forget to change META file as well
+ 
+ ALL=pa_ulex.cma ulexing.cma
+-OCAMLBUILD=ocamlbuild -byte-plugin
++OCAMLBUILD=ocamlbuild -use-ocamlfind -byte-plugin
+ 
+ all::
+ 	$(OCAMLBUILD) $(ALL)
+diff -rupN ulex-1.1.orig/_tags ulex-1.1/_tags
+--- ulex-1.1.orig/_tags	2015-06-10 21:31:17.605000000 +0200
++++ ulex-1.1/_tags	2015-06-10 21:32:09.380000000 +0200
+@@ -1,3 +1,4 @@
++true: package(camlp4)
+ "pa_ulex.ml": camlp4orf, use_camlp4
+ <test.*> or "custom_ulexing.ml": use_ulex
+ # true: use_ulex
diff --git a/pkgs/development/ocaml-modules/ulex/default.nix b/pkgs/development/ocaml-modules/ulex/default.nix
index 28950078f39e..6e1925fa0532 100644
--- a/pkgs/development/ocaml-modules/ulex/default.nix
+++ b/pkgs/development/ocaml-modules/ulex/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, ocaml, findlib }:
+{stdenv, fetchurl, ocaml, findlib, camlp4}:
 
 let
   ocaml_version = (builtins.parseDrvName ocaml.name).version;
@@ -17,7 +17,9 @@ stdenv.mkDerivation {
 
   createFindlibDestdir = true;
 
-  buildInputs = [ocaml findlib];
+  buildInputs = [ocaml findlib camlp4];
+
+  patches = [ ./camlp4.patch ];
 
   buildFlags = "all all.opt";
 
