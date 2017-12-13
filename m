From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kicad-unstable: set version
Date: Wed, 13 Dec 2017 21:31:48 +0000
Message-ID: <32648.patch.f3141570417b@nixpkgs.nixlore.dev>
In-Reply-To: <32648@nixpkgs.nixlore.dev>
References: <32648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32648/commits/f3141570417b7352317dbf80e8c027b49e6ef454
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/unstable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/unstable.nix b/pkgs/applications/science/electronics/kicad/unstable.nix
index ba5e5f79702b..c04b0f3a6227 100644
--- a/pkgs/applications/science/electronics/kicad/unstable.nix
+++ b/pkgs/applications/science/electronics/kicad/unstable.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     sha256 = "15cc81h7nh5dk6gj6mc4ylcgdznfriilhb43n1g3xwyq3s8iaibz";
   };
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Nightly" ]
+  cmakeFlags = [ "-DKICAD_VERSION=${version}" ]
     ++ optionals (oceSupport) [ "-DKICAD_USE_OCE=ON" "-DOCE_DIR=${opencascade_oce}" ]
     ++ optional (ngspiceSupport) "-DKICAD_SPICE=ON"
     ++ optionals (scriptingSupport) [
