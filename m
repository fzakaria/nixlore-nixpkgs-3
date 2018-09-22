From: "Igor Tarasov" <i.s.tarasov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] grpc: 1.10.1 -> 1.15.0
Date: Sat, 22 Sep 2018 20:19:03 +0000
Message-ID: <47184.patch.f30dcb61d11d@nixpkgs.nixlore.dev>
In-Reply-To: <47184@nixpkgs.nixlore.dev>
References: <47184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47184/commits/f30dcb61d11d30898598c5cda9a53f0959b799bc
X-GitHub-Login: tarigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/grpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
index 7f680b6b59bf..25460c2b74ed 100644
--- a/pkgs/development/libraries/grpc/default.nix
+++ b/pkgs/development/libraries/grpc/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, cmake, zlib, c-ares, pkgconfig, openssl, protobuf, gflags }:
 
 stdenv.mkDerivation rec {
-  version = "1.10.1";
+  version = "1.15.0";
   name = "grpc-${version}";
   src = fetchurl {
     url = "https://github.com/grpc/grpc/archive/v${version}.tar.gz";
-    sha256 = "0l721r24d6wz889vz4g6i67ijz0zc0ah967i3immi90zdmjwlyjg";
+    sha256 = "0jv3p7i047ay6jak4i9fr9fs39w760hfl4ls0mzgih2i7i7w6g01";
   };
   nativeBuildInputs = [ cmake pkgconfig ];
   buildInputs = [ zlib c-ares c-ares.cmake-config openssl protobuf gflags ];
