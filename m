From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] Build libLAS with LASzip support
Date: Tue, 30 May 2017 14:21:22 +0000
Message-ID: <26240.patch.30c9c54271c4@nixpkgs.nixlore.dev>
In-Reply-To: <26240@nixpkgs.nixlore.dev>
References: <26240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26240/commits/30c9c54271c461e6978cbb461301046047385b3c
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libLAS/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libLAS/default.nix b/pkgs/development/libraries/libLAS/default.nix
index aafcf86e4a62..272a9774a7f4 100644
--- a/pkgs/development/libraries/libLAS/default.nix
+++ b/pkgs/development/libraries/libLAS/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DGDAL_CONFIG=${gdal}/bin/gdal-config"
+    "-DWITH_LASZIP=ON"
+    "-DLASZIP_INCLUDE_DIR=${LASzip}/include"
   ];
 
   postFixup = stdenv.lib.optionalString stdenv.isDarwin ''
