From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] ocamlPackages.ppx_optcomp: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:28 +0000
Message-ID: <25534.patch.6d2ce1928285@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/6d2ce192828588d38656f0e393073f578b8a5491
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_optcomp-0.9.nix       | 10 ++++++++++
 pkgs/top-level/ocaml-packages.nix                      |  3 +++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_optcomp-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_optcomp-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_optcomp-0.9.nix
new file mode 100644
index 000000000000..0e1790f90286
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_optcomp-0.9.nix
@@ -0,0 +1,10 @@
+{newBuildOcamlJane, ppx_core}:
+
+newBuildOcamlJane {
+  name = "ppx_optcomp";
+  hash = "1wfj6fnh92s81yncq7yyhmax7j6zpjj1sg1f3qa1f9c5kf4kkzrd";
+
+  propagatedBuildInputs = [ ppx_core ];
+
+  meta.description = "Optional compilation for OCaml";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d10f1c3b5aae..4c65ad35edc1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -597,6 +597,9 @@ let
         oasis = ocaml_oasis; }
       else callPackage ../development/ocaml-modules/janestreet/ppx-optcomp.nix {};
 
+    ppx_optcomp_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_optcomp-0.9.nix {
+      ppx_core = ppx_core_0_9; };
+
     ppx_driver = callPackage ../development/ocaml-modules/janestreet/ppx-driver.nix {};
 
     ppx_type_conv =
