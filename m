From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] ocamlPackage.variantslib: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:38 +0000
Message-ID: <25534.patch.778982f2e735@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/778982f2e735d2baf75ff0c27b56f967903cf93f
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/variantslib-0.9.nix       | 10 ++++++++++
 pkgs/top-level/ocaml-packages.nix                      |  3 +++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/variantslib-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/variantslib-0.9.nix b/pkgs/development/ocaml-modules/janestreet/variantslib-0.9.nix
new file mode 100644
index 000000000000..228c2b0869b2
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/variantslib-0.9.nix
@@ -0,0 +1,10 @@
+{newBuildOcamlJane, ppx_driver, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "variantslib";
+  hash = "0kj53n62193j58q9vip8lfhhyf6w9d25wyvxzc163hx5m68yw0fz";
+
+  propagatedBuildInputs = [ ppx_driver ocaml-migrate-parsetree ];
+
+  meta.description = "OCaml variants as first class values";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5dcc53de9581..f33718fdfd26 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -766,6 +766,9 @@ let
       then callPackage ../development/ocaml-modules/janestreet/variantslib.nix {}
       else variantslib_p4;
 
+    variantslib_0_9 = callPackage ../development/ocaml-modules/janestreet/variantslib-0.9.nix {
+      ppx_driver = ppx_driver_0_9; };
+
     bin_prot =
       if lib.versionOlder "4.02" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/bin_prot.nix {}
