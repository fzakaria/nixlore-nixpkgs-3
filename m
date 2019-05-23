From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/80] Do not build openssl test server when cross-compiling
Date: Thu, 23 May 2019 20:55:25 +0000
Message-ID: <61972.patch.e0bd7a61ffff@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/e0bd7a61ffffbdb4b35e12d745924d7d2a4a3153
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwebsockets/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
index 1b3620a2ab79..5de0037b1cfc 100644
--- a/pkgs/development/libraries/libwebsockets/default.nix
+++ b/pkgs/development/libraries/libwebsockets/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, stdenv, cmake, openssl, zlib, libuv }:
+{ fetchFromGitHub, stdenv, lib, cmake, openssl, zlib, libuv }:
 
 stdenv.mkDerivation rec {
   name = "libwebsockets-${version}";
@@ -12,8 +12,10 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ openssl zlib libuv ];
-  nativeBuildInputs = [ cmake openssl ]; # Needed natively for test key generation
-  cmakeFlags = [ "-DLWS_WITH_PLUGINS=ON" ];
+  nativeBuildInputs = [ cmake ];
+  cmakeFlags = [ "-DLWS_WITH_PLUGINS=ON" ] ++
+               lib.optional (stdenv.hostPlatform.config != stdenv.buildPlatform.config)
+                 "-DLWS_WITHOUT_TEST_SERVER=ON";
 
   meta = {
     description = "Light, portable C library for websockets";
