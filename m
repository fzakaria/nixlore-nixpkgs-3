From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] ocamlPackages.ppx_compare: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:33 +0000
Message-ID: <25534.patch.d46bef1b1fe4@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/d46bef1b1fe42b681913b11d7902066e61fbee42
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_compare-0.9.nix     | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  5 +++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_compare-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_compare-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_compare-0.9.nix
new file mode 100644
index 000000000000..bfdb254fe944
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_compare-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, base, ppx_core, ppx_driver, ppx_metaquot, ppx_type_conv,
+ ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_compare";
+  hash = "0wrszpvn1nms5sb5rb29p7z1wmqyd15gfzdj4ax8f843p5ywx3w9";
+
+  propagatedBuildInputs =
+   [ base ppx_core ppx_driver ppx_metaquot ppx_type_conv ocaml-migrate-parsetree ];
+
+  meta.description = "Generation of comparison functions from types";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a9baddcb7d3d..67f525bb5825 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -624,6 +624,11 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_compare-113_33_00.nix {}
       else callPackage ../development/ocaml-modules/janestreet/ppx-compare.nix {};
 
+    ppx_compare_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_compare-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9;
+      ppx_type_conv = ppx_type_conv_0_9; };
+
     ppx_here = callPackage ../development/ocaml-modules/janestreet/ppx-here.nix {};
 
     ppx_sexp_conv =
