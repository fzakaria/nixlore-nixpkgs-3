From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] ocamlPackage.ppx_custom_printf: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:35 +0000
Message-ID: <25534.patch.1de2f1299a61@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/1de2f1299a61b99079d6fa42cda34e3d1d99494e
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../janestreet/ppx_custom_printf-0.9.nix             | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  5 +++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_custom_printf-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_custom_printf-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_custom_printf-0.9.nix
new file mode 100644
index 000000000000..d46cf9323e56
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_custom_printf-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, ppx_core, ppx_driver, ppx_metaquot, ppx_sexp_conv,
+ ppx_traverse, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_custom_printf";
+  hash = "0cjy2c2c5g3qxqvwx1yb6p7kbmmpnpb1hll55f7a44x215lg8x19";
+
+  propagatedBuildInputs = [ ppx_core ppx_driver ppx_metaquot
+    ppx_sexp_conv ppx_traverse ocaml-migrate-parsetree ];
+
+  meta.description = "Printf-style format-strings for user-defined string conversion";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 797a4d4e2a30..5d509fa36c89 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -669,6 +669,11 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_custom_printf-113_33_00.nix {}
       else callPackage ../development/ocaml-modules/janestreet/ppx-custom-printf.nix {};
 
+    ppx_custom_printf_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_custom_printf-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9;
+      ppx_sexp_conv = ppx_sexp_conv_0_9; };
+
     ppx_enumerate =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_enumerate-113_33_00.nix {}
