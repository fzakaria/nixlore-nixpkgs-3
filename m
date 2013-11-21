From: "Kim Simmons" <zoomulator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grafx2: Some simplification in the package file.
Date: Thu, 21 Nov 2013 10:23:00 +0000
Message-ID: <1262.patch.1e44b5999603@nixpkgs.nixlore.dev>
In-Reply-To: <1262@nixpkgs.nixlore.dev>
References: <1262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1262/commits/1e44b5999603153e0c6ca08cf0d661aca559c180
X-GitHub-Login: Zoomulator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/grafx2/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/grafx2/default.nix b/pkgs/applications/graphics/grafx2/default.nix
index 938f5bb497f2..d6b2044bff3c 100644
--- a/pkgs/applications/graphics/grafx2/default.nix
+++ b/pkgs/applications/graphics/grafx2/default.nix
@@ -12,10 +12,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ SDL SDL_image SDL_ttf libpng zlib lua5 pkgconfig ];
 
-  buildPhase = ''
-    cd src
-    make
-  '';
+  preBuild = "cd src";
 
   installPhase = ''
     mkdir -p "$out"
