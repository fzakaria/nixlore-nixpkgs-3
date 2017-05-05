From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] ocamlPackages.ppx_type_conv: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:31 +0000
Message-ID: <25534.patch.33d359d7908d@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/33d359d7908df16d6693efdc90738a4376c23d72
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_type_conv-0.9.nix     | 10 ++++++++++
 pkgs/top-level/ocaml-packages.nix                      |  4 ++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_type_conv-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_type_conv-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_type_conv-0.9.nix
new file mode 100644
index 000000000000..d69fea6507f4
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_type_conv-0.9.nix
@@ -0,0 +1,10 @@
+{newBuildOcamlJane, ppx_core, ppx_driver, ppx_metaquot, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_type_conv";
+  hash = "0a0gxjvjiql9vg37k0akn8xr5724nv3xb7v37xpidv7ld927ks7p";
+
+  propagatedBuildInputs = [ ppx_core ppx_driver ppx_metaquot ocaml-migrate-parsetree ];
+
+  meta.description = "Support Library for type-driven code generators";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 50a05288369f..8da92d9973ab 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -615,6 +615,10 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_type_conv-113_33_02.nix { }
       else callPackage ../development/ocaml-modules/janestreet/ppx-type-conv.nix {};
 
+    ppx_type_conv_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_type_conv-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_driver = ppx_driver_0_9; };
+
     ppx_compare =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_compare-113_33_00.nix {}
