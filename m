From: "Eric Merritt" <eric@afiniate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/40] ocaml-typeconv: upgrade to 112.01.01
Date: Tue, 12 May 2015 12:58:10 +0000
Message-ID: <7823.patch.82e098fd9319@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823/commits/82e098fd9319fe4e23c98819972fa3a0206442bf
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/typeconv/109.60.01.nix      | 28 +++++++++++++++++++
 .../ocaml-modules/typeconv/112.01.01.nix      | 20 +++++++++++++
 .../ocaml-modules/typeconv/default.nix        | 28 -------------------
 pkgs/top-level/all-packages.nix               |  8 ++++--
 4 files changed, 54 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/typeconv/109.60.01.nix
 create mode 100644 pkgs/development/ocaml-modules/typeconv/112.01.01.nix
 delete mode 100644 pkgs/development/ocaml-modules/typeconv/default.nix

diff --git a/pkgs/development/ocaml-modules/typeconv/109.60.01.nix b/pkgs/development/ocaml-modules/typeconv/109.60.01.nix
new file mode 100644
index 000000000000..359f906ce347
--- /dev/null
+++ b/pkgs/development/ocaml-modules/typeconv/109.60.01.nix
@@ -0,0 +1,28 @@
+{stdenv, fetchurl, ocaml, findlib, camlp4}:
+
+let
+  ocaml_version = (builtins.parseDrvName ocaml.name).version;
+in
+
+assert stdenv.lib.versionOlder "4.00" ocaml_version;
+
+stdenv.mkDerivation {
+  name = "ocaml-typeconv-109.60.01";
+
+  src = fetchurl {
+    url = https://github.com/janestreet/type_conv/archive/109.60.01.tar.gz;
+    sha256 = "0lpxri68glgq1z2pp02rp45cb909xywbff8d4idljrf6fzzil2zx";
+  };
+
+  buildInputs = [ocaml findlib camlp4];
+
+  createFindlibDestdir = true;
+
+  meta = {
+    homepage = "http://forge.ocamlcore.org/projects/type-conv/";
+    description = "Support library for OCaml preprocessor type conversions";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = ocaml.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ z77z ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/typeconv/112.01.01.nix b/pkgs/development/ocaml-modules/typeconv/112.01.01.nix
new file mode 100644
index 000000000000..fd7ebc28b977
--- /dev/null
+++ b/pkgs/development/ocaml-modules/typeconv/112.01.01.nix
@@ -0,0 +1,20 @@
+{stdenv, fetchurl, buildOcaml}:
+
+buildOcaml rec {
+  minimumSupportedOcamlVersion = "4.02";
+
+  name = "typeconv";
+  version = "112.01.01";
+
+  src = fetchurl {
+    url = "https://github.com/janestreet/type_conv/archive/${version}.tar.gz";
+    sha256 = "dbbc33b7ab420e8442d79ba4308ea6c0c16903b310d33525be18841159aa8855";
+  };
+
+  meta = {
+    homepage = "https://github.com/janestreet/type_conv/";
+    description = "Support library for preprocessor type conversions";
+    license = stdenv.lib.licenses.asl20;
+    maintainers = with stdenv.lib.maintainers; [ z77z ericbmerritt ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/typeconv/default.nix b/pkgs/development/ocaml-modules/typeconv/default.nix
deleted file mode 100644
index 359f906ce347..000000000000
--- a/pkgs/development/ocaml-modules/typeconv/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{stdenv, fetchurl, ocaml, findlib, camlp4}:
-
-let
-  ocaml_version = (builtins.parseDrvName ocaml.name).version;
-in
-
-assert stdenv.lib.versionOlder "4.00" ocaml_version;
-
-stdenv.mkDerivation {
-  name = "ocaml-typeconv-109.60.01";
-
-  src = fetchurl {
-    url = https://github.com/janestreet/type_conv/archive/109.60.01.tar.gz;
-    sha256 = "0lpxri68glgq1z2pp02rp45cb909xywbff8d4idljrf6fzzil2zx";
-  };
-
-  buildInputs = [ocaml findlib camlp4];
-
-  createFindlibDestdir = true;
-
-  meta = {
-    homepage = "http://forge.ocamlcore.org/projects/type-conv/";
-    description = "Support library for OCaml preprocessor type conversions";
-    license = stdenv.lib.licenses.lgpl21;
-    platforms = ocaml.meta.platforms;
-    maintainers = with stdenv.lib.maintainers; [ z77z ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 438629e93cb0..ef55701f917f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4294,9 +4294,13 @@ let
     };
 
     typeconv_108_08_00 = callPackage ../development/ocaml-modules/typeconv/108.08.00.nix { };
+    typeconv_109_60_01 = callPackage ../development/ocaml-modules/typeconv/109.60.01.nix { };
+    typeconv_112_01_01 = callPackage ../development/ocaml-modules/typeconv/112.01.01.nix { };
     ocaml_typeconv =
-      if lib.versionOlder "4.00" ocaml_version
-      then callPackage ../development/ocaml-modules/typeconv { }
+      if lib.versionOlder "4.02" ocaml_version
+      then typeconv_112_01_01
+      else if lib.versionOlder "4.00" ocaml_version
+      then typeconv_109_60_01
       else if lib.versionOlder "3.12" ocaml_version
       then typeconv_108_08_00
       else null;
