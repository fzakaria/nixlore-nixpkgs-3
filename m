From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] ocamlPackage.ppx_fields_conv: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:37 +0000
Message-ID: <25534.patch.e476f634a9de@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/e476f634a9dea28c4bade15e964f1b8950677735
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_fields_conv-0.9.nix | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  6 ++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_fields_conv-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_fields_conv-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_fields_conv-0.9.nix
new file mode 100644
index 000000000000..5a2069c766a6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_fields_conv-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, fieldslib, ppx_core, ppx_driver, ppx_metaquot,
+ ppx_type_conv, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_fields_conv";
+  hash = "0qp8zgmk58iskzrkf4g06i471kg6lrh3wqpy9klrb8pp9mg0xr9z";
+
+  propagatedBuildInputs = [ fieldslib ppx_core ppx_driver ppx_metaquot
+    ppx_type_conv ocaml-migrate-parsetree ];
+
+  meta.description = "Generation of accessor and iteration functions for OCaml records";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1d4a9179e1f7..5dcc53de9581 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -689,6 +689,12 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_fields_conv-113_33_00.nix {}
       else callPackage ../development/ocaml-modules/janestreet/ppx-fields-conv.nix {};
 
+    ppx_fields_conv_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_fields_conv-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9;
+      ppx_type_conv = ppx_type_conv_0_9;
+      fieldslib = fieldslib_0_9; };
+
     ppx_let =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_let-113_33_00.nix {}
