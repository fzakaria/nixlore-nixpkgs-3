From: "Francesco Gazzetta" <francygazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] megaglest: do not build tests
Date: Thu, 21 Dec 2017 19:59:29 +0000
Message-ID: <32949.patch.28fe4ce07502@nixpkgs.nixlore.dev>
In-Reply-To: <32949@nixpkgs.nixlore.dev>
References: <32949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32949/commits/28fe4ce07502947513a4e8dc2b77813501e35026
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/megaglest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/megaglest/default.nix b/pkgs/games/megaglest/default.nix
index 742b1e793708..52506275eb0d 100644
--- a/pkgs/games/megaglest/default.nix
+++ b/pkgs/games/megaglest/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
     glib cppunit fontconfig freetype ftgl glew libogg libvorbis makeWrapper mesa_glu ];
 
   configurePhase = ''
-    cmake -DCMAKE_INSTALL_PREFIX=$out -DBUILD_MEGAGLEST_TESTS=ON
+    cmake -DCMAKE_INSTALL_PREFIX=$out
   '';
 
   postInstall =  ''
