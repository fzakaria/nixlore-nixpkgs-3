From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] ocamlPackage.fieldslib: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:36 +0000
Message-ID: <25534.patch.dd28592d3bd8@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/dd28592d3bd8e49e8893c3b5f143afb8080713c6
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/fieldslib-0.9.nix        | 11 +++++++++++
 pkgs/top-level/ocaml-packages.nix                     |  3 +++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/fieldslib-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/fieldslib-0.9.nix b/pkgs/development/ocaml-modules/janestreet/fieldslib-0.9.nix
new file mode 100644
index 000000000000..5e92f7335a2a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/fieldslib-0.9.nix
@@ -0,0 +1,11 @@
+{newBuildOcamlJane, base, ppx_driver, ocaml-migrate-parsetree}:
+
+newBuildOcamlJane {
+  name = "fieldslib";
+  hash = "1wxh59888l1bfz9ipnbcas58gwg744icaixzdbsg4v8f7wymc501";
+
+  propagatedBuildInputs =
+   [ base ppx_driver ocaml-migrate-parsetree ];
+
+  meta.description = "OCaml record fields as first class values";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5d509fa36c89..1d4a9179e1f7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -743,6 +743,9 @@ let
       then callPackage ../development/ocaml-modules/janestreet/fieldslib.nix {}
       else fieldslib_p4;
 
+    fieldslib_0_9 = callPackage ../development/ocaml-modules/janestreet/fieldslib-0.9.nix {
+      ppx_driver = ppx_driver_0_9; };
+
     sexplib =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/sexplib-113_33_00.nix {}
