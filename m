From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] ocamlPackages.ppx_metaquot: init at 0.9.0
Date: Fri, 05 May 2017 14:03:30 +0000
Message-ID: <25534.patch.1c4f1fad01d4@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/1c4f1fad01d48c905610ebc77dee0bc7666d3b17
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_metaquot-0.9.nix      | 10 ++++++++++
 pkgs/top-level/ocaml-packages.nix                      |  4 ++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_metaquot-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_metaquot-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_metaquot-0.9.nix
new file mode 100644
index 000000000000..1f6c1deeb0d5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_metaquot-0.9.nix
@@ -0,0 +1,10 @@
+{newBuildOcamlJane, ppx_core, ppx_driver, ppx_traverse_builtins, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_metaquot";
+  hash = "15qfd3s4x2pz006nx5316laxd3gqqi472x432qg4rfx4yh3vn31k";
+
+  propagatedBuildInputs = [ ppx_core ppx_driver ppx_traverse_builtins ocaml-migrate-parsetree ];
+
+  meta.description = "Metaquotations for ppx_ast";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d4c662079b8a..50a05288369f 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -606,6 +606,10 @@ let
       ppx_core = ppx_core_0_9;
       ppx_optcomp = ppx_optcomp_0_9; };
 
+    ppx_metaquot = callPackage ../development/ocaml-modules/janestreet/ppx_metaquot-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9; };
+
     ppx_type_conv =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_type_conv-113_33_02.nix { }
