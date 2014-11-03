From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] initial expressions for ocamlPackages ppx_tools-0.99.2 and rpc-1.5.1
Date: Mon, 03 Nov 2014 14:44:05 +0000
Message-ID: <4806.patch.5942bd63360e@nixpkgs.nixlore.dev>
In-Reply-To: <4806@nixpkgs.nixlore.dev>
References: <4806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4806/commits/5942bd63360e69a59c2034c779cc57dea51dc888
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_tools/default.nix       | 27 +++++++++++++++++++
 .../development/ocaml-modules/rpc/default.nix | 20 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_tools/default.nix
 create mode 100644 pkgs/development/ocaml-modules/rpc/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
new file mode 100644
index 000000000000..f03d3a3f20d9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_tools/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, ocaml, findlib }:
+
+let
+  ocaml_version = (builtins.parseDrvName ocaml.name).version;
+  version = "0.99.2";
+in
+stdenv.mkDerivation {
+  name = "ppx_tools-${version}";
+
+  src = fetchurl {
+    url = "http://github.com/alainfrisch/ppx_tools/archive/ppx_tools_${version}.tar.gz";
+    sha256 = "1v2dgjkqkwjdqj6xp6mc9gn0w806prrrpsv3l9lxfx05x8i804lq";
+  };
+
+  buildInputs = [ ocaml findlib ];
+
+  preBuild = if ocaml_version != "4.02.1" then ''
+    substituteInPlace Makefile --replace "-safe-string" ""
+  '' else null;
+
+  createFindlibDestdir = true;
+  
+  meta = with stdenv.lib;
+    { description = "Tools for authors of ppx rewriters and other syntactic tools";
+      maintainers = with maintainers; [ emery ];
+    };
+}
diff --git a/pkgs/development/ocaml-modules/rpc/default.nix b/pkgs/development/ocaml-modules/rpc/default.nix
new file mode 100644
index 000000000000..b879caa7a79b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/rpc/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, ocaml, findlib, ocaml_lwt, ocaml_typeconv, xmlm, camlp4 }:
+
+let version = "1.5.1"; in
+stdenv.mkDerivation {
+  name = "rpc-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/ocaml-rpc/archive/${version}.tar.gz";
+    sha256 = "1q7mkrrzi1kzidlzqk8wdcx1zhf4l25fl91ajh04mdpzmlw05j25";
+  };
+
+  buildInputs = [ ocaml findlib ocaml_lwt ocaml_typeconv xmlm camlp4 ];
+
+  createFindlibDestdir = true;
+  
+  meta = with stdenv.lib;
+    { description = "Library to deal with RPCs in OCaml";
+      maintainers = with maintainers; [ emery ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b55ca2d35af9..12a47655d056 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3716,8 +3716,12 @@ let
 
     pprint = callPackage ../development/ocaml-modules/pprint { };
 
+    ppx_tools = callPackage ../development/ocaml-modules/ppx_tools { };
+
     pycaml = callPackage ../development/ocaml-modules/pycaml { };
 
+    rpc = callPackage ../development/ocaml-modules/rpc { };
+
     sqlite3EZ = callPackage ../development/ocaml-modules/sqlite3EZ { };
 
     twt = callPackage ../development/ocaml-modules/twt { };
