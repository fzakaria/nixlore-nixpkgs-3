From: "Ingo Bormuth" <mail@ibormuth.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] js_of_ocaml: fix jbuild (explicitly call bash)
Date: Sun, 24 Sep 2017 18:55:26 +0000
Message-ID: <29749.patch.b60c42bef92f@nixpkgs.nixlore.dev>
In-Reply-To: <29749@nixpkgs.nixlore.dev>
References: <29749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29749/commits/b60c42bef92f2c9d7b45f4587e6ef82f183a1b34
X-GitHub-Login: ibor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix     |  2 ++
 pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix b/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
index a4852a8aba07..678988da0bbd 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
@@ -11,5 +11,7 @@ stdenv.mkDerivation rec {
 
 	propagatedBuildInputs = [ js_of_ocaml-compiler uchar ];
 
+  patches = [ ./jbuild.diff ];
+
 	buildPhase = "jbuilder build -p js_of_ocaml";
 }
diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff b/pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff
new file mode 100644
index 000000000000..a44d2a0970ba
--- /dev/null
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/jbuild.diff
@@ -0,0 +1,11 @@
+--- ./lib/jbuild	1970-01-01 01:00:01.000000000 +0100
++++ ./lib/jbuild	2017-09-22 19:53:06.608652132 +0200
+@@ -11,7 +11,7 @@
+  ((targets (js_of_ocaml_stubs.c))
+   (deps ((file generate_stubs.sh)(glob_files *.ml)))
+   (action (with-stdout-to ${@}
+-           (run ./generate_stubs.sh)))
++           (run bash generate_stubs.sh)))
+   ))
+ 
+ (rule
