From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openjk: comment why we set DCMAKE_INSTALL_PREFIX
Date: Wed, 23 Aug 2017 16:23:17 +0000
Message-ID: <28512.patch.ff68bcd563d8@nixpkgs.nixlore.dev>
In-Reply-To: <28512@nixpkgs.nixlore.dev>
References: <28512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28512/commits/ff68bcd563d853a2aca26c7ca28b0efac9337a54
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openjk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/openjk/default.nix b/pkgs/games/openjk/default.nix
index dc6d3595416b..02afa0a8edc2 100644
--- a/pkgs/games/openjk/default.nix
+++ b/pkgs/games/openjk/default.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper cmake ];
   buildInputs = [ libjpeg zlib libpng mesa_noglu SDL2 ];
 
+  # move from $out/JediAcademy to $out/opt/JediAcademy
   preConfigure = ''
     cmakeFlagsArray=("-DCMAKE_INSTALL_PREFIX=$out/opt")
   '';
