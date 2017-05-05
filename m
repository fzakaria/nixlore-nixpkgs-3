From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] ocamlPackages.ppx_sexp_conv: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:32 +0000
Message-ID: <25534.patch.d3aa741a78d9@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/d3aa741a78d9db8100d4912155c4f899465f7952
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_sexp_conv-0.9.nix   | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  6 ++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_sexp_conv-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_sexp_conv-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_sexp_conv-0.9.nix
new file mode 100644
index 000000000000..4b69577e9d04
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_sexp_conv-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, ppx_core, ppx_driver, ppx_metaquot, ppx_type_conv,
+ sexplib, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_sexp_conv";
+  hash = "03cg2sym0wvpd5l7q4w9bclp589z5byygwsmnnq9h1ih56cmd55l";
+
+  propagatedBuildInputs =
+   [ ppx_core ppx_driver ppx_metaquot ppx_type_conv sexplib ocaml-migrate-parsetree ];
+
+  meta.description = "Generation of S-expression conversion functions from type definitions";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 8da92d9973ab..a9baddcb7d3d 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -631,6 +631,12 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_sexp_conv-113_33_01.nix { }
       else callPackage ../development/ocaml-modules/janestreet/ppx-sexp-conv.nix {};
 
+    ppx_sexp_conv_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_sexp_conv-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9;
+      ppx_type_conv = ppx_type_conv_0_9;
+      sexplib = sexplib_0_9; };
+
     ppx_assert = callPackage ../development/ocaml-modules/janestreet/ppx-assert.nix {};
 
     ppx_inline_test =
