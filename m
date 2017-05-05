From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] ocamlPackage.ppx_variants_conv: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:39 +0000
Message-ID: <25534.patch.27fbdf8f67f9@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/27fbdf8f67f95f0f17f507b5cb4bbfc118295e28
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../janestreet/ppx_variants_conv-0.9.nix             | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  6 ++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_variants_conv-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_variants_conv-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_variants_conv-0.9.nix
new file mode 100644
index 000000000000..09746ff005d4
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_variants_conv-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, ppx_core, ppx_driver, ppx_metaquot, ppx_type_conv,
+ variantslib, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_variants_conv";
+  hash = "1xayhyglgbdjqvb9123kjbwjcv0a3n3302nb0j7g8gmja8w5y834";
+
+  propagatedBuildInputs = [ ppx_core ppx_driver ppx_metaquot ppx_type_conv
+    variantslib ocaml-migrate-parsetree ];
+
+  meta.description = "Generation of accessor and iteration functions for OCaml variant types";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f33718fdfd26..0c40e6faf18b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -725,6 +725,12 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_variants_conv-113_33_00.nix {}
       else callPackage ../development/ocaml-modules/janestreet/ppx-variants-conv.nix {};
 
+    ppx_variants_conv_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_variants_conv-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9;
+      ppx_type_conv = ppx_type_conv_0_9;
+      variantslib = variantslib_0_9; };
+
     ppx_expect =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_expect-113_33_01.nix {}
