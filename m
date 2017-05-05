From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] ocamlPackages.bin_prot: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:40 +0000
Message-ID: <25534.patch.8e45df60e6f8@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/8e45df60e6f8543e176bcf6d23408ead5eaa1937
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/bin_prot-0.9.nix        | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  9 +++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/bin_prot-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/bin_prot-0.9.nix b/pkgs/development/ocaml-modules/janestreet/bin_prot-0.9.nix
new file mode 100644
index 000000000000..be5e64ce9880
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/bin_prot-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, base, ppx_compare, ppx_custom_printf, ppx_driver,
+ ppx_fields_conv, ppx_sexp_conv, ppx_variants_conv, sexplib, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "bin_prot";
+  hash = "0cy6lhksx4jypkrnj3ha31p97ghslki0bx5rpnzc2v28mfp6pzh1";
+
+  propagatedBuildInputs = [ base ppx_compare ppx_custom_printf ppx_driver
+    ppx_fields_conv ppx_sexp_conv ppx_variants_conv sexplib ocaml-migrate-parsetree ];
+
+  meta.description = "Binary protocol generator";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 0c40e6faf18b..712538e83cf3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -780,6 +780,15 @@ let
       then callPackage ../development/ocaml-modules/janestreet/bin_prot.nix {}
       else bin_prot_p4;
 
+    bin_prot_0_9 = callPackage ../development/ocaml-modules/janestreet/bin_prot-0.9.nix {
+      ppx_compare = ppx_compare_0_9;
+      ppx_custom_printf = ppx_custom_printf_0_9;
+      ppx_driver = ppx_driver_0_9;
+      ppx_fields_conv = ppx_fields_conv_0_9;
+      ppx_sexp_conv = ppx_sexp_conv_0_9;
+      ppx_variants_conv = ppx_variants_conv_0_9;
+      sexplib = sexplib_0_9; };
+
     core_kernel =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/core_kernel-113_33_01.nix {}
