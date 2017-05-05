From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] ocamlPackages.ppx_traverse: init at 0.9.0
Date: Fri, 05 May 2017 14:03:34 +0000
Message-ID: <25534.patch.340a3ea785cc@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/340a3ea785cca9da5302710a697c31c18bffe3cb
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_traverse-0.9.nix     | 11 +++++++++++
 pkgs/top-level/ocaml-packages.nix                     |  5 +++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_traverse-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_traverse-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_traverse-0.9.nix
new file mode 100644
index 000000000000..4cfcc9e3233e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_traverse-0.9.nix
@@ -0,0 +1,11 @@
+{newBuildOcamlJane, ppx_core, ppx_driver, ppx_metaquot, ppx_type_conv, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_traverse";
+  hash = "1sdqgwyq0w71i03vhc5jq4jk6rsbgwhvain48fnrllpkb5kj2la2";
+
+  propagatedBuildInputs =
+   [ ppx_core ppx_driver ppx_metaquot ppx_type_conv ocaml-migrate-parsetree ];
+
+  meta.description = "Automatic generation of open recursion classes";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 67f525bb5825..797a4d4e2a30 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -659,6 +659,11 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_bin_prot-113_33_00.nix {}
       else callPackage ../development/ocaml-modules/janestreet/ppx-bin-prot.nix {};
 
+    ppx_traverse = callPackage ../development/ocaml-modules/janestreet/ppx_traverse-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9;
+      ppx_type_conv = ppx_type_conv_0_9; };
+
     ppx_custom_printf =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_custom_printf-113_33_00.nix {}
