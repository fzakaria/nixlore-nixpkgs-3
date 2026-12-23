From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docfd: 12.3.2 -> 13.3.0
Date: Wed, 23 Dec 2026 19:13:51 +0000
Message-ID: <606583.patch.e35b7aa6b638@nixpkgs.nixlore.dev>
In-Reply-To: <606583@nixpkgs.nixlore.dev>
References: <606583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606583/commits/e35b7aa6b63885fc3a62eec29edf77ed815ab4f7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/do/docfd/nottui-unix.patch | 30 -------------------------
 pkgs/by-name/do/docfd/package.nix       | 24 +++++++-------------
 2 files changed, 8 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/do/docfd/nottui-unix.patch

diff --git a/pkgs/by-name/do/docfd/nottui-unix.patch b/pkgs/by-name/do/docfd/nottui-unix.patch
deleted file mode 100644
index 738c7871dafc..000000000000
--- a/pkgs/by-name/do/docfd/nottui-unix.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/bin/UI_base.ml b/bin/UI_base.ml
-index efb1d14..ce6a2a4 100644
---- a/bin/UI_base.ml
-+++ b/bin/UI_base.ml
-@@ -787,7 +787,7 @@ let ui_loop ~quit ~term root =
-       if term_width <> prev_term_width || term_height <> prev_term_height then (
-         Lwd.set Vars.term_width_height (term_width, term_height)
-       );
--      Nottui.Ui_loop.step
-+      Nottui_unix.step
-         ~process_event:true
-         ~timeout:0.05
-         ~renderer
-diff --git a/bin/dune b/bin/dune
-index c4905a4..7c7b55d 100644
---- a/bin/dune
-+++ b/bin/dune
-@@ -44,9 +44,10 @@
-             containers.unix
-             cmdliner
-             fmt
--            notty
--            notty.unix
-+            notty-community
-+            notty-community.unix
-             nottui
-+            nottui-unix
-             lwd
-             oseq
-             eio
diff --git a/pkgs/by-name/do/docfd/package.nix b/pkgs/by-name/do/docfd/package.nix
index 13fb3aa028cc..65966f902504 100644
--- a/pkgs/by-name/do/docfd/package.nix
+++ b/pkgs/by-name/do/docfd/package.nix
@@ -3,7 +3,6 @@
   ocamlPackages,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   python3,
   dune,
   makeWrapper,
@@ -15,28 +14,17 @@
 
 ocamlPackages.buildDunePackage rec {
   pname = "docfd";
-  version = "12.3.2";
+  version = "13.3.0";
 
-  minimalOCamlVersion = "5.1";
+  minimalOCamlVersion = "5.2";
 
   src = fetchFromGitHub {
     owner = "darrenldl";
     repo = "docfd";
-    rev = version;
-    hash = "sha256-d7c72jXadwBtUqarfdGnEDo9yFwCAeEX0GGVqCe70Ak=";
+    tag = version;
+    hash = "sha256-ZYfGMC5k2sdzR7u2BFR/az5yu345rzv1IBGjcze77oo=";
   };
 
-  patches = [
-    # Compatibility with nottui ≥ 0.4
-    ./nottui-unix.patch
-    # Compatibility with lwd ≥ 0.5
-    (fetchpatch {
-      url = "https://github.com/darrenldl/docfd/commit/439ff57e80778f684cf8526b3b33c745a02da2a7.patch";
-      includes = [ "*.ml" ];
-      hash = "sha256-bB+zta2VcrDd42FUD9ExBui787LmtN3PMyb/MJQO7u0=";
-    })
-  ];
-
   nativeBuildInputs = [
     python3
     dune
@@ -44,12 +32,14 @@ ocamlPackages.buildDunePackage rec {
   ];
 
   buildInputs = with ocamlPackages; [
+    angstrom
     cmdliner
     containers-data
     decompress
     diet
     digestif
     eio_main
+    fmt
     lwd
     nottui
     nottui-unix
@@ -63,6 +53,7 @@ ocamlPackages.buildDunePackage rec {
     re
     spelll
     timedesc
+    uucp
     uuseg
     yojson
   ];
@@ -87,6 +78,7 @@ ocamlPackages.buildDunePackage rec {
       integration with common text editors and other file viewers.
     '';
     homepage = "https://github.com/darrenldl/docfd";
+    changelog = "https://github.com/darrenldl/docfd/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.kamadorueda ];
     platforms = lib.platforms.all;
