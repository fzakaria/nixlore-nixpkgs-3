From: "Ingo Bormuth" <mail@ibormuth.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] js_of_ocaml: Use patchShebangs instead of manual patch
Date: Sun, 24 Sep 2017 18:55:29 +0000
Message-ID: <29749.patch.8d0367864a87@nixpkgs.nixlore.dev>
In-Reply-To: <29749@nixpkgs.nixlore.dev>
References: <29749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29749/commits/8d0367864a8788ab54ffcd0c94cfda3d1de6e62c
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix     |  4 ++--
 pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff | 11 -----------
 2 files changed, 2 insertions(+), 13 deletions(-)
 delete mode 100644 pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix b/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
index 678988da0bbd..d8c289015b2f 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
@@ -9,9 +9,9 @@ stdenv.mkDerivation rec {
 
 	buildInputs = [ ocaml findlib jbuilder ocaml-migrate-parsetree ppx_tools_versioned ];
 
-	propagatedBuildInputs = [ js_of_ocaml-compiler uchar ];
+  postPatch = "patchShebangs lib/generate_stubs.sh";
 
-  patches = [ ./jbuild.diff ];
+	propagatedBuildInputs = [ js_of_ocaml-compiler uchar ];
 
 	buildPhase = "jbuilder build -p js_of_ocaml";
 }
diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff b/pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff
deleted file mode 100644
index a44d2a0970ba..000000000000
--- a/pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff
+++ /dev/null
@@ -1,11 +0,0 @@
---- ./lib/jbuild	1970-01-01 01:00:01.000000000 +0100
-+++ ./lib/jbuild	2017-09-22 19:53:06.608652132 +0200
-@@ -11,7 +11,7 @@
-  ((targets (js_of_ocaml_stubs.c))
-   (deps ((file generate_stubs.sh)(glob_files *.ml)))
-   (action (with-stdout-to ${@}
--           (run ./generate_stubs.sh)))
-+           (run bash generate_stubs.sh)))
-   ))
- 
- (rule
