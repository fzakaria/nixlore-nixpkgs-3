From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrow-cpp: disable zstd
Date: Mon, 22 Oct 2018 19:09:57 +0000
Message-ID: <48833.patch.63d123f67479@nixpkgs.nixlore.dev>
In-Reply-To: <48833@nixpkgs.nixlore.dev>
References: <48833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48833/commits/63d123f67479efbde7f4f2af8e54066f99055481
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"compression-test" fails when built against zstd 1.3.6

Fixes: c8f7188f171 ('zstd: 1.3.5 -> 1.3.6 (#47965)')
Fixes: #47965
---
 pkgs/development/libraries/arrow-cpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 77ce77dee5ad..87460a08cec3 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, symlinkJoin, fetchurl, fetchFromGitHub, boost, brotli, cmake, double-conversion, flatbuffers, gflags, glog, gtest, lz4, perl, python, rapidjson, snappy, thrift, which, zlib, zstd }:
+{ stdenv, symlinkJoin, fetchurl, fetchFromGitHub, boost, brotli, cmake, double-conversion, flatbuffers, gflags, glog, gtest, lz4, perl, python, rapidjson, snappy, thrift, which, zlib }:
 
 let
   parquet-testing = fetchFromGitHub {
@@ -52,11 +52,11 @@ stdenv.mkDerivation rec {
   SNAPPY_HOME = symlinkJoin { name="snappy-wrap"; paths = [ snappy snappy.dev ]; };
   THRIFT_HOME = thrift;
   ZLIB_HOME = symlinkJoin { name="zlib-wrap"; paths = [ zlib zlib.dev ]; };
-  ZSTD_HOME = zstd;
 
   cmakeFlags = [
     "-DARROW_PYTHON=ON"
     "-DARROW_PARQUET=ON"
+    "-DARROW_WITH_ZSTD=OFF" # broken after upgrade to zstd 1.3.6
   ];
 
   doInstallCheck = true;
