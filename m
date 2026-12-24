From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kazv: 0.6.0 -> 0.7.0
Date: Thu, 24 Dec 2026 08:19:40 +0000
Message-ID: <606814.patch.972b7a55e382@nixpkgs.nixlore.dev>
In-Reply-To: <606814@nixpkgs.nixlore.dev>
References: <606814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606814/commits/972b7a55e3823dd9e4a88b9ae405ab4b9c20366a
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazv/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kazv/package.nix b/pkgs/by-name/ka/kazv/package.nix
index c993bb727046..04c0ad035bff 100644
--- a/pkgs/by-name/ka/kazv/package.nix
+++ b/pkgs/by-name/ka/kazv/package.nix
@@ -13,18 +13,19 @@
   nlohmann_json,
   pkg-config,
   qt6,
+  qt6Packages,
   zug,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kazv";
-  version = "0.6.0";
+  version = "0.7.0";
 
   # Heavily mirrored. Click "Clone" at https://iron.lily-is.land/diffusion/K/ to see all mirrors
   src = fetchgit {
     url = "https://iron.lily-is.land/diffusion/K/kazv.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7o6xUt/cryOg71/R33VBGpubskqlm9eYGSTyoGderDA=";
+    hash = "sha256-UnGfsUQY7oUVevj9gf0JtaVctUKI5MUEVeS3N1Tc4I0=";
   };
 
   nativeBuildInputs = [
@@ -47,9 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
     libkazv
     nlohmann_json
     qt6.qtbase
+    qt6.qthttpserver
     qt6.qtimageformats
     qt6.qtmultimedia
     qt6.qtwayland
+    qt6Packages.qcoro
     zug
   ];
 
