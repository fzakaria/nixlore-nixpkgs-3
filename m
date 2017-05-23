From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libminc: build shared libs
Date: Tue, 23 May 2017 20:01:09 +0000
Message-ID: <26032.patch.00fb4a42d6d6@nixpkgs.nixlore.dev>
In-Reply-To: <26032@nixpkgs.nixlore.dev>
References: <26032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26032/commits/00fb4a42d6d64f614a8ce0e62a8a85d1ae8eb9f1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libminc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libminc/default.nix b/pkgs/development/libraries/libminc/default.nix
index 217ce20c6cfb..1b040df7c17d 100644
--- a/pkgs/development/libraries/libminc/default.nix
+++ b/pkgs/development/libraries/libminc/default.nix
@@ -12,11 +12,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib netcdf hdf5 ];
 
-  cmakeFlags = [ "-DBUILD_TESTING=${if doCheck then "ON" else "OFF"}"
+  cmakeFlags = [ "-DLIBMINC_BUILD_SHARED_LIBS=ON"
                  "-DLIBMINC_MINC1_SUPPORT=ON" ];
 
   checkPhase = "ctest";
-  doCheck = true;
 
   meta = with stdenv.lib; {
     homepage = https://github.com/BIC-MNI/libminc;
