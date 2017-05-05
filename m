From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] ocamlPackages.ppx_core: add new version 0.9.0
Date: Fri, 05 May 2017 14:03:27 +0000
Message-ID: <25534.patch.190141fbcc5c@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534/commits/190141fbcc5ce94aa80b0aeac81c0656643b432f
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/ppx_core-0.9.nix        | 12 ++++++++++++
 pkgs/top-level/ocaml-packages.nix                    |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_core-0.9.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_core-0.9.nix b/pkgs/development/ocaml-modules/janestreet/ppx_core-0.9.nix
new file mode 100644
index 000000000000..40a4a87625ab
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_core-0.9.nix
@@ -0,0 +1,12 @@
+{newBuildOcamlJane, base, ocaml-compiler-libs, ppx_ast,
+ ppx_traverse_builtins, stdio}:
+
+newBuildOcamlJane {
+  name = "ppx_core";
+  hash = "15400zxxkqdimmjpdjcs36gcbxbrhylmaczlzwd6x65v1h9aydz3";
+
+  propagatedBuildInputs =
+   [ base ocaml-compiler-libs ppx_ast ppx_traverse_builtins stdio ];
+
+  meta.description = "Jane Street's standard library for ppx rewriters";
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b2451ef31dc8..d10f1c3b5aae 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -589,6 +589,8 @@ let
       then callPackage ../development/ocaml-modules/janestreet/ppx_core-113_33_01.nix {}
       else callPackage ../development/ocaml-modules/janestreet/ppx-core.nix {};
 
+    ppx_core_0_9  = callPackage ../development/ocaml-modules/janestreet/ppx_core-0.9.nix {};
+
     ppx_optcomp =
       if lib.versionOlder "4.03" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/ppx_optcomp-113_33_01.nix {
