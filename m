From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] Adds ocaml-magick-0.34
Date: Mon, 29 Dec 2014 00:25:42 +0000
Message-ID: <5496.patch.8f2588f0ce6f@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/8f2588f0ce6fc842640163bf3124c4403ecc1226
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package aims to provide the ImageMagick methods to OCaml

Homepage: http://www.linux-nantes.org/~fmonnier/OCaml/ImageMagick/
---
 .../ocaml-modules/magick/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/magick/default.nix

diff --git a/pkgs/development/ocaml-modules/magick/default.nix b/pkgs/development/ocaml-modules/magick/default.nix
new file mode 100644
index 000000000000..2d24fefa2053
--- /dev/null
+++ b/pkgs/development/ocaml-modules/magick/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, which, pkgconfig, ocaml, findlib, imagemagick }:
+
+stdenv.mkDerivation {
+  name = "ocaml-magick-0.34";
+  src = fetchurl {
+    url = http://www.linux-nantes.org/~fmonnier/OCaml/ImageMagick/ImageMagick/OCaml-ImageMagick-0.34.tgz;
+    sha256 = "0gn9l2qdr8gby2x8c2mb59x1kipb2plr45rbq6ymcxyi0wmzfh3q";
+  };
+
+  nativeBuildInputs = [ which pkgconfig ];
+  buildInputs = [ ocaml findlib imagemagick ];
+
+  createFindlibDestdir = true;
+
+  installTargets = [ "find_install" ];
+
+  meta = {
+    homepage = http://www.linux-nantes.org/~fmonnier/OCaml/ImageMagick/;
+    description = "ImageMagick Binding for OCaml";
+    license = stdenv.lib.licenses.mit;
+    platforms = imagemagick.meta.platforms;
+    maintainers = with stdenv.lib.maintainers; [ vbgl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 832db1b71e4d..30573b4aff91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3707,6 +3707,8 @@ let
 
     macaque = callPackage ../development/ocaml-modules/macaque { };
 
+    magick = callPackage ../development/ocaml-modules/magick { };
+
     menhir = callPackage ../development/ocaml-modules/menhir { };
 
     merlin = callPackage ../development/tools/ocaml/merlin { };
