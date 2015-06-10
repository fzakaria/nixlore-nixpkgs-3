From: "Matthew Maurer" <maurer@matthewmaurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Added ocaml bitstring library
Date: Wed, 10 Jun 2015 15:49:25 +0000
Message-ID: <8271.patch.b284d08e9502@nixpkgs.nixlore.dev>
In-Reply-To: <8271@nixpkgs.nixlore.dev>
References: <8271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8271/commits/b284d08e95022e4ddc70373abe28b181b29a93f7
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bitstring/default.nix       | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/bitstring/default.nix

diff --git a/pkgs/development/ocaml-modules/bitstring/default.nix b/pkgs/development/ocaml-modules/bitstring/default.nix
new file mode 100644
index 000000000000..d9ee743b2432
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bitstring/default.nix
@@ -0,0 +1,24 @@
+{stdenv, fetchurl, ocaml, findlib, camlp4, time}:
+
+let
+  version = "2.0.4";
+in 
+ 
+stdenv.mkDerivation {
+  name = "ocaml-bitstring-${version}"; 
+  src = fetchurl {
+    url = "http://bitstring.googlecode.com/files/ocaml-bitstring-${version}.tar.gz";
+    sha256 = "0mapzn2ls5qcrzjm1az50lqjj76ldkmz4fbv2phc9w6smab50qy5";
+  };
+
+  buildInputs = [ocaml findlib camlp4 time];
+
+  createFindlibDestdir = true;
+
+  meta = with stdenv.lib; {
+    description = "The ocaml-bitstring project adds Erlang-style bitstrings and matching over bitstrings as a syntax extension and library for OCaml.";
+    homepage = http://code.google.com/p/bitstring/;
+    license = licenses.lgpl21;
+    platforms = ocaml.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6616c76f9a5d..ecbe5d4456d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4152,6 +4152,8 @@ let
 
     bolt = callPackage ../development/ocaml-modules/bolt { };
 
+    bitstring = callPackage ../development/ocaml-modules/bitstring { };
+
     camlidl = callPackage ../development/tools/ocaml/camlidl { };
 
     camlp4 =
