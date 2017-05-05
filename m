From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] ocamlPackages.ppx_driver: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:29 +0000
Message-ID: <25534.patch.56811aa401eb@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/56811aa401ebc0378c1929a2e78785be72afbfc7
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more recent 0.9.1 version exists but it fails to compile with this expression.
---
 .../ocaml-modules/janestreet/ppx_driver-0.9.nix      | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_driver-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_driver-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_driver-0.9.nix
new file mode 100644
index 000000000000..3c14bdd9f0c0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_driver-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, ocamlbuild, ppx_core, ppx_optcomp, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "ppx_driver";
+  hash = "1w3khwnvy18nkh673zrbhcs6051hs7z5z5dib7npkvpxndw22hwj";
+
+  buildInputs = [ ocamlbuild ];
+
+  propagatedBuildInputs = [ ppx_core ppx_optcomp ocaml-migrate-parsetree ];
+
+  meta.description = "Feature-full driver for OCaml AST transformers";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4c65ad35edc1..d4c662079b8a 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -602,6 +602,10 @@ let
 
     ppx_driver = callPackage ../development/ocaml-modules/janestreet/ppx-driver.nix {};
 
+    ppx_driver_0_9 = callPackage ../development/ocaml-modules/janestreet/ppx_driver-0.9.nix {
+      ppx_core = ppx_core_0_9;
+      ppx_optcomp = ppx_optcomp_0_9; };
+
     ppx_type_conv =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_type_conv-113_33_02.nix { }
