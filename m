From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] Adds ocaml-lablgtk-extras
Date: Sat, 17 Jan 2015 11:01:20 +0000
Message-ID: <5812.patch.7169b87664d5@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/7169b87664d5c07e5867ecb48dc680d2ed5370a3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lablgtk-extras is a collection of libraries and modules useful when
developing OCaml/LablGtk2 applications.

Homepage: http://gtk-extras.forge.ocamlcore.org/
---
 .../ocaml-modules/lablgtk-extras/1.4.nix      | 23 ++++++++++++++++++
 .../ocaml-modules/lablgtk-extras/default.nix  | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
 create mode 100644 pkgs/development/ocaml-modules/lablgtk-extras/default.nix

diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix b/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
new file mode 100644
index 000000000000..fbe9898fd81e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/lablgtk-extras/1.4.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, ocaml, findlib, camlp4, config-file, lablgtk, xmlm }:
+
+stdenv.mkDerivation {
+  name = "ocaml-lablgtk-extras-1.4";
+  src = fetchurl {
+    url = http://forge.ocamlcore.org/frs/download.php/1282/lablgtkextras-1.4.tar.gz;
+    sha256 = "09fqxwdib7r9yxynknc9gv3jw2hnhj5cak7q5jngk6m8rzvmhfcc";
+  };
+
+  buildInputs = [ ocaml findlib camlp4 ];
+  propagatedBuildInputs = [ config-file lablgtk xmlm ];
+
+  createFindlibDestdir = true;
+
+  meta = {
+    platforms = ocaml.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ vbgl ];
+    homepage = http://gtk-extras.forge.ocamlcore.org/;
+    description = "A collection of libraries and modules useful when developing OCaml/LablGtk2 applications";
+    license = stdenv.lib.licenses.lgpl2Plus;
+    branch = "1.4";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/lablgtk-extras/default.nix b/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
new file mode 100644
index 000000000000..80e5a72abf52
--- /dev/null
+++ b/pkgs/development/ocaml-modules/lablgtk-extras/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, ocaml, findlib, camlp4, config-file, lablgtk, xmlm }:
+
+assert stdenv.lib.versionAtLeast (stdenv.lib.getVersion ocaml) "4.02";
+
+stdenv.mkDerivation {
+  name = "ocaml-lablgtk-extras-1.5";
+  src = fetchurl {
+    url = https://forge.ocamlcore.org/frs/download.php/1453/lablgtkextras-1.5.tar.gz;
+    sha256 = "1bgflgadmy2nqnqjf34zja0jy6f9wpqq8x22qcfilj9g8c9wkrmi";
+  };
+
+  buildInputs = [ ocaml findlib camlp4 ];
+  propagatedBuildInputs = [ config-file lablgtk xmlm ];
+
+  createFindlibDestdir = true;
+
+  meta = {
+    platforms = ocaml.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ vbgl ];
+    homepage = http://gtk-extras.forge.ocamlcore.org/;
+    description = "A collection of libraries and modules useful when developing OCaml/LablGtk2 applications";
+    license = stdenv.lib.licenses.lgpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 775efdc5d949..74298308a00a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3758,6 +3758,11 @@ let
       inherit (gnome) libgnomecanvas libglade gtksourceview;
     };
 
+    lablgtk-extras =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/lablgtk-extras { }
+      else callPackage ../development/ocaml-modules/lablgtk-extras/1.4.nix { };
+
     lablgtkmathview = callPackage ../development/ocaml-modules/lablgtkmathview {
       gtkmathview = callPackage ../development/libraries/gtkmathview { };
     };
