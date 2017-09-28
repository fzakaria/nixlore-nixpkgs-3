From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] guile-sdl2: 0.1.0 -> 0.2.0
Date: Thu, 28 Sep 2017 05:01:51 +0000
Message-ID: <29887.patch.8543e31f66af@nixpkgs.nixlore.dev>
In-Reply-To: <29887@nixpkgs.nixlore.dev>
References: <29887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29887/commits/8543e31f66aff5359b0f5c8cd8807580ee2d177b
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autoconf, automake, and running `./bootstrap` is no longer required
because we are now building from the tarball, which includes the
generated ./configure script.
---
 .../guile-modules/guile-sdl2/default.nix        | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-sdl2/default.nix b/pkgs/development/guile-modules/guile-sdl2/default.nix
index 5c741d5242dc..b20fc162ef3b 100644
--- a/pkgs/development/guile-modules/guile-sdl2/default.nix
+++ b/pkgs/development/guile-modules/guile-sdl2/default.nix
@@ -1,29 +1,24 @@
-{ stdenv, fetchgit, autoconf, automake, guile, libtool, pkgconfig
+{ stdenv, fetchurl, guile, libtool, pkgconfig
 , SDL2, SDL2_image, SDL2_ttf, SDL2_mixer
 }:
 
 let
   name = "${pname}-${version}";
   pname = "guile-sdl2";
-  version = "0.1.0";
+  version = "0.2.0";
 in stdenv.mkDerivation {
   inherit name;
 
-  src = fetchgit {
-    url = "git://dthompson.us/guile-sdl2.git";
-    rev = "048f80ddb5c6b03b87bba199a99a6f22d911bfff";
-    sha256 = "1v7bc2bsddb46qdzq7cyzlw5i2y175kh66mbzbjky85sjfypb084";
+  src = fetchurl {
+    url = "https://files.dthompson.us/${pname}/${name}.tar.gz";
+    sha256 = "0yq9lsl17cdvj77padvpk3jcw2g6g0pck9jrchc7n2767rrc012b";
   };
 
   buildInputs = [
-    autoconf automake guile libtool pkgconfig
+    guile libtool pkgconfig
     SDL2 SDL2_image SDL2_ttf SDL2_mixer
   ];
 
-  preConfigurePhases = [ "bootstrapPhase" ];
-
-  bootstrapPhase = "./bootstrap";
-
   configureFlags = [
     "--with-libsdl2-prefix=${SDL2}"
     "--with-libsdl2-image-prefix=${SDL2_image}"
