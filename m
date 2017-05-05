From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] newBuildOcamlJane: new builder for recent package versions
Date: Fri, 05 May 2017 14:03:25 +0000
Message-ID: <25534.patch.b3d5e9516956@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/b3d5e951695634209c9a93e884bae11d11667008
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../janestreet/newBuildOcamlJane.nix          | 25 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/newBuildOcamlJane.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/newBuildOcamlJane.nix b/pkgs/development/ocaml-modules/janestreet/newBuildOcamlJane.nix
new file mode 100644
index 000000000000..8bdd5901f958
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/newBuildOcamlJane.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, ocaml, jbuilder, findlib }:
+
+{ name, version ? "0.9.0", buildInputs ? [], hash, ...}@args:
+
+stdenv.mkDerivation (args // {
+  name = "ocaml${ocaml.version}-${name}-${version}";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "janestreet";
+    repo = name;
+    rev = "v${version}";
+    sha256 = hash;
+  };
+
+  buildInputs = [ ocaml jbuilder findlib ] ++ buildInputs;
+
+  inherit (jbuilder) installPhase;
+
+  meta = {
+    license = stdenv.lib.licenses.asl20;
+    inherit (ocaml.meta) platforms;
+    homepage = "https://github.com/janestreet/${name}";
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index cf2b676a5d4f..d9fbd52f4ff5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -578,6 +578,8 @@ let
 
     buildOcamlJane = callPackage ../development/ocaml-modules/janestreet/buildOcamlJane.nix {};
 
+    newBuildOcamlJane = callPackage ../development/ocaml-modules/janestreet/newBuildOcamlJane.nix {};
+
     ocaml-compiler-libs = callPackage ../development/ocaml-modules/janestreet/ocaml-compiler-libs.nix {};
 
     ppx_ast = callPackage ../development/ocaml-modules/janestreet/ppx_ast.nix {};
