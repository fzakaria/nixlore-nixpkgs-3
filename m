From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add bisect_ppx and bisect_ppx-ocamlbuild
Date: Fri, 30 Nov 2018 11:48:13 +0000
Message-ID: <51276.patch.7621523fc19d@nixpkgs.nixlore.dev>
In-Reply-To: <51276@nixpkgs.nixlore.dev>
References: <51276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51276/commits/7621523fc19d76a6fe8715a25159557b872fc6af
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bisect_ppx-ocamlbuild/default.nix         | 32 ++++++++++++++++++
 .../ocaml-modules/bisect_ppx/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  3 ++
 3 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
 create mode 100644 pkgs/development/ocaml-modules/bisect_ppx/default.nix

diff --git a/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix b/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
new file mode 100644
index 000000000000..e4d5c22c187f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, ocaml, dune, findlib, ocamlbuild }:
+
+let version = "1.4.0"; in
+
+stdenv.mkDerivation {
+  name = "ocaml${ocaml.version}-bisect_ppx-ocamlbuild-${version}";
+
+  src = fetchFromGitHub {
+    owner = "aantron";
+    repo = "bisect_ppx";
+    rev = version;
+    sha256 = "1plhm4pvrhpapz5zaks194ji1fgzmp13y942g10pbn9m7kgkqg4h";
+  };
+
+  buildInputs = [
+    ocaml
+    dune
+    findlib
+    ocamlbuild
+  ];
+
+  buildPhase = "dune build -p bisect_ppx-ocamlbuild";
+
+  inherit (dune) installPhase;
+
+  meta = {
+    homepage = https://github.com/aantron/bisect_ppx;
+    platforms = ocaml.meta.platforms or [];
+    description = "Code coverage for OCaml";
+    license = stdenv.lib.licenses.mpl20;
+  };
+}
diff --git a/pkgs/development/ocaml-modules/bisect_ppx/default.nix b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
new file mode 100644
index 000000000000..7b39cd1968f0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchFromGitHub, ocaml, dune, findlib, ocaml-migrate-parsetree, ppx_tools_versioned }:
+
+let version = "1.4.0"; in
+
+stdenv.mkDerivation {
+  name = "ocaml${ocaml.version}-bisect_ppx-${version}";
+
+  src = fetchFromGitHub {
+    owner = "aantron";
+    repo = "bisect_ppx";
+    rev = version;
+    sha256 = "1plhm4pvrhpapz5zaks194ji1fgzmp13y942g10pbn9m7kgkqg4h";
+  };
+
+  buildInputs = [
+    ocaml
+    dune
+    findlib
+    ocaml-migrate-parsetree
+    ppx_tools_versioned
+  ];
+
+  buildPhase = "dune build -p bisect_ppx";
+
+  inherit (dune) installPhase;
+
+  meta = {
+    homepage = https://github.com/aantron/bisect_ppx;
+    platforms = ocaml.meta.platforms or [];
+    description = "Code coverage for OCaml";
+    license = stdenv.lib.licenses.mpl20;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cf06b52c5ba0..7d03651eac91 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -131,6 +131,9 @@ let
 
     bin_prot_p4 = callPackage ../development/ocaml-modules/bin_prot { };
 
+    bisect_ppx = callPackage ../development/ocaml-modules/bisect_ppx { };
+    bisect_ppx-ocamlbuild = callPackage ../development/ocaml-modules/bisect_ppx-ocamlbuild { };
+
     ocaml_cairo = callPackage ../development/ocaml-modules/ocaml-cairo { };
 
     cairo2 = callPackage ../development/ocaml-modules/cairo2 { };
