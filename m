From: "Eric Merritt" <eric@afiniate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] ocaml-sexplib: upgrade to 112.24.01
Date: Tue, 12 May 2015 12:58:12 +0000
Message-ID: <7823.patch.cac000d73a81@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823/commits/cac000d73a81e400e9e49cd14fb6070bea34df5a
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/sexplib/111.25.00.nix       | 29 +++++++++++++++++++
 .../ocaml-modules/sexplib/112.24.01.nix       | 21 ++++++++++++++
 .../ocaml-modules/sexplib/default.nix         | 29 -------------------
 pkgs/top-level/all-packages.nix               |  8 +++--
 4 files changed, 56 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/sexplib/111.25.00.nix
 create mode 100644 pkgs/development/ocaml-modules/sexplib/112.24.01.nix
 delete mode 100644 pkgs/development/ocaml-modules/sexplib/default.nix

diff --git a/pkgs/development/ocaml-modules/sexplib/111.25.00.nix b/pkgs/development/ocaml-modules/sexplib/111.25.00.nix
new file mode 100644
index 000000000000..61d46e205fa6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/sexplib/111.25.00.nix
@@ -0,0 +1,29 @@
+{stdenv, fetchurl, ocaml, findlib, type_conv, camlp4}:
+
+let
+  ocaml_version = (builtins.parseDrvName ocaml.name).version;
+in
+
+assert stdenv.lib.versionOlder "4.00" ocaml_version;
+
+stdenv.mkDerivation {
+  name = "ocaml-sexplib-111.25.00";
+
+  src = fetchurl {
+    url = https://ocaml.janestreet.com/ocaml-core/111.25.00/individual/sexplib-111.25.00.tar.gz;
+    sha256 = "0qh0zqp5nakqpmmhh4x7cg03vqj3j2bj4zj0nqdlksai188p9ila";
+  };
+
+  buildInputs = [ocaml findlib];
+  propagatedBuildInputs = [type_conv camlp4];
+
+  createFindlibDestdir = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://ocaml.janestreet.com/;
+    description = "Library for serializing OCaml values to and from S-expressions";
+    license = licenses.asl20;
+    maintainers = [ maintainers.vbgl maintainers.ericbmerritt ];
+    platforms = ocaml.meta.platforms;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/sexplib/112.24.01.nix b/pkgs/development/ocaml-modules/sexplib/112.24.01.nix
new file mode 100644
index 000000000000..b63b5af05e82
--- /dev/null
+++ b/pkgs/development/ocaml-modules/sexplib/112.24.01.nix
@@ -0,0 +1,21 @@
+{stdenv, buildOcaml, fetchurl, type_conv, camlp4}:
+
+buildOcaml rec {
+  minimumSupportedOcamlVersion = "4.02";
+  name = "sexplib";
+  version = "112.24.01";
+
+  src = fetchurl {
+    url = "https://github.com/janestreet/sexplib/archive/${version}.tar.gz";
+    sha256 = "5f776aee295cc51c952aecd4b74b52dd2b850c665cc25b3d69bc42014d3ba073";
+  };
+
+  propagatedBuildInputs = [ type_conv camlp4 ];
+
+  meta = with stdenv.lib; {
+    homepage = https://ocaml.janestreet.com/;
+    description = "Library for serializing OCaml values to and from S-expressions";
+    license = licenses.asl20;
+    maintainers = [ maintainers.ericbmerritt ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/sexplib/default.nix b/pkgs/development/ocaml-modules/sexplib/default.nix
deleted file mode 100644
index f816f80e51ee..000000000000
--- a/pkgs/development/ocaml-modules/sexplib/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{stdenv, fetchurl, ocaml, findlib, type_conv, camlp4}:
-
-let
-  ocaml_version = (builtins.parseDrvName ocaml.name).version;
-in
-
-assert stdenv.lib.versionOlder "4.00" ocaml_version;
-
-stdenv.mkDerivation {
-  name = "ocaml-sexplib-111.25.0";
-
-  src = fetchurl {
-    url = https://ocaml.janestreet.com/ocaml-core/111.25.00/individual/sexplib-111.25.00.tar.gz;
-    sha256 = "0qh0zqp5nakqpmmhh4x7cg03vqj3j2bj4zj0nqdlksai188p9ila";
-  };
-
-  buildInputs = [ocaml findlib];
-  propagatedBuildInputs = [type_conv camlp4];
-
-  createFindlibDestdir = true;
-
-  meta = with stdenv.lib; {
-    homepage = https://ocaml.janestreet.com/;
-    description = "Library for serializing OCaml values to and from S-expressions";
-    license = licenses.asl20;
-    maintainers = [ maintainers.vbgl ];
-    platforms = ocaml.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87bb768d4e68..5abd701501b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4304,10 +4304,14 @@ let
       else null;
 
     sexplib_108_08_00 = callPackage ../development/ocaml-modules/sexplib/108.08.00.nix { };
+    sexplib_111_25_00 = callPackage ../development/ocaml-modules/sexplib/111.25.00.nix { };
+    sexplib_112_24_01 = callPackage ../development/ocaml-modules/sexplib/112.24.01.nix { };
 
     ocaml_sexplib =
-      if lib.versionOlder "4.00" ocaml_version
-      then callPackage ../development/ocaml-modules/sexplib { }
+      if lib.versionOlder "4.02" ocaml_version
+      then sexplib_112_24_01
+      else if lib.versionOlder "4.00" ocaml_version
+      then sexplib_111_25_00
       else if lib.versionOlder "3.12" ocaml_version
       then sexplib_108_08_00
       else null;
