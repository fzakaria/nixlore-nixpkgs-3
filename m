From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] arrow-cpp: python -> python2
Date: Sat, 11 Jan 2020 23:12:35 +0000
Message-ID: <77535.patch.2f9f705fdce3@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/2f9f705fdce35b71b111a3148e44d871bbf9c326
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrow-cpp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
index 87684a4bbe4a..72e477bbbe41 100644
--- a/pkgs/development/libraries/arrow-cpp/default.nix
+++ b/pkgs/development/libraries/arrow-cpp/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchurl, fetchFromGitHub, fixDarwinDylibNames, autoconf, boost
 , brotli, cmake, double-conversion, flatbuffers, gflags, glog, gtest, lz4, perl
-, python, rapidjson, snappy, thrift, uriparser, which, zlib, zstd
+, python2, rapidjson, snappy, thrift, uriparser, which, zlib, zstd
 , enableShared ? true }:
 
 let
@@ -33,7 +33,7 @@ in stdenv.mkDerivation rec {
   };
 
   patches = [
-    # patch to fix python-test
+    # patch to fix python2-test
     ./darwin.patch
   ] ++ lib.optionals (!enableShared) [
     # The shared jemalloc lib is unused and breaks in static mode due to missing -fpic.
@@ -60,8 +60,8 @@ in stdenv.mkDerivation rec {
     uriparser
     zlib
     zstd
-    python.pkgs.python
-    python.pkgs.numpy
+    python2.pkgs.python
+    python2.pkgs.numpy
   ];
 
   preConfigure = ''
