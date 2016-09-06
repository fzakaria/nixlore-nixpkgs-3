From: "Julien Dehos" <dehos@lisic.univ-littoral.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sfml: install pkg-config files
Date: Tue, 06 Sep 2016 11:59:31 +0000
Message-ID: <18359.patch.f327279512a4@nixpkgs.nixlore.dev>
In-Reply-To: <18359@nixpkgs.nixlore.dev>
References: <18359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18359/commits/f327279512a43f2a4da43ea5bfab27134e03c5d0
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sfml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/sfml/default.nix b/pkgs/development/libraries/sfml/default.nix
index 934137a8b6de..3257737744e0 100644
--- a/pkgs/development/libraries/sfml/default.nix
+++ b/pkgs/development/libraries/sfml/default.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ cmake libX11 freetype libjpeg openal flac libvorbis glew
                   libXrandr libXrender udev xcbutilimage
                 ];
+  cmakeFlags = [ "-DSFML_INSTALL_PKGCONFIG_FILES=yes" ];
   meta = with stdenv.lib; {
     homepage = http://www.sfml-dev.org/;
     description = "Simple and fast multimedia library";
