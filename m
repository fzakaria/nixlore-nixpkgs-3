From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] k3d: 0.8.0.3 -> 0.8.0.5
Date: Tue, 16 Aug 2016 22:19:16 +0000
Message-ID: <17783.patch.b78ea7bad36e@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/b78ea7bad36e4d536ae441713c967c0a2ea3c371
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed1fcd1b029c79bcce28cb166ad643b27ceb4c87)
---
 pkgs/applications/graphics/k3d/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/graphics/k3d/default.nix b/pkgs/applications/graphics/k3d/default.nix
index f204114a5813..f5987684c002 100644
--- a/pkgs/applications/graphics/k3d/default.nix
+++ b/pkgs/applications/graphics/k3d/default.nix
@@ -1,14 +1,16 @@
-{ stdenv, fetchurl, unzip, ftgl, glew, asciidoc
+{ stdenv, fetchFromGitHub, unzip, ftgl, glew, asciidoc
 , cmake, mesa, zlib, python, expat, libxml2, libsigcxx, libuuid, freetype
 , libpng, boost, doxygen, cairomm, pkgconfig, imagemagick, libjpeg, libtiff
 , gettext, intltool, perl, gtkmm, glibmm, gtkglext, pangox_compat, libXmu }:
 
 stdenv.mkDerivation rec {
-  version = "0.8.0.3";
+  version = "0.8.0.5";
   name = "k3d-${version}";
-  src = fetchurl {
-    url = "https://github.com/K-3D/k3d/archive/${name}.zip";
-    sha256 = "09ywwvlk8hh1357pnal96kc40ma4jq7776hqk0609rgz13s6babp";
+  src = fetchFromGitHub {
+    owner = "K-3D";
+    repo = "k3d";
+    rev = name;
+    sha256 = "0q05d51vhnmrq887n15frpwkhx8w7n20h2sc1lpr338jzpryihb3";
   };
   
   cmakeFlags = "-DK3D_BUILD_DOCS=false -DK3D_BUILD_GUIDE=false";
