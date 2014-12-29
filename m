From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] ocaml-camlpdf: update from 1.7.2 to 2.1.1
Date: Mon, 29 Dec 2014 00:26:31 +0000
Message-ID: <5496.patch.c0fe8aa939cc@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/c0fe8aa939cc9c148d9053aa9f435d04afb3703a
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/camlpdf/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlpdf/default.nix b/pkgs/development/ocaml-modules/camlpdf/default.nix
index 9c6bae89f689..9946366de01f 100644
--- a/pkgs/development/ocaml-modules/camlpdf/default.nix
+++ b/pkgs/development/ocaml-modules/camlpdf/default.nix
@@ -1,11 +1,12 @@
-{stdenv, fetchgit, ocaml, findlib, ncurses}:
+{ stdenv, fetchgit, ocaml, findlib, ncurses }:
 
-stdenv.mkDerivation {
-  name = "ocaml-camlpdf-1.7.2";
+stdenv.mkDerivation rec {
+  version = "2.1.1";
+  name = "ocaml-camlpdf-${version}";
   src = fetchgit {
     url = https://github.com/johnwhitington/camlpdf.git;
-    rev = "73ee0c4cc71e4d5f2f046d0b41d301e0df1d78d9";
-    sha256 = "0n3jpkwbh0qi282hvsvgz0hv9lwwd8rqy3pwgmpqr0rmbim8wss5";
+    rev = "refs/tags/v${version}";
+    sha256 = "118656hc3zv5nwmbhr6llvb7q2pbxk2hz95bv8x4879a9qsnb4xr";
   };
 
   buildInputs = [ ocaml findlib ncurses ];
@@ -16,7 +17,7 @@ stdenv.mkDerivation {
     3c3
     < version="1.7.1"
     ---
-    > version="1.7.2"
+    > version="${version}"
     EOF
   '';
 
