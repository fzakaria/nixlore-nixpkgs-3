From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP: grpc fix static musl build
Date: Fri, 03 Jan 2020 12:40:31 +0000
Message-ID: <76877.patch.273c56bbc310@nixpkgs.nixlore.dev>
In-Reply-To: <76877@nixpkgs.nixlore.dev>
References: <76877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76877/commits/273c56bbc310bfe0946053a809f442f06ced7bfe
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/grpc/default.nix | 7 +++++--
 pkgs/top-level/static.nix                   | 3 +++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
index abcd3abaf309..9b1937b9f3f0 100644
--- a/pkgs/development/libraries/grpc/default.nix
+++ b/pkgs/development/libraries/grpc/default.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchFromGitHub, fetchpatch, cmake, zlib, c-ares, pkgconfig, openssl, protobuf, gflags }:
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, zlib, c-ares, pkgconfig, openssl, protobuf, gflags
+, enableShared ? true
+}:
 
 stdenv.mkDerivation rec {
   version = "1.26.0"; # N.B: if you change this, change pythonPackages.grpcio and pythonPackages.grpcio-tools to a matching version too
@@ -27,8 +29,9 @@ stdenv.mkDerivation rec {
       "-DgRPC_SSL_PROVIDER=package"
       "-DgRPC_PROTOBUF_PROVIDER=package"
       "-DgRPC_GFLAGS_PROVIDER=package"
-      "-DBUILD_SHARED_LIBS=ON"
+      "-DBUILD_SHARED_LIBS=${if enableShared then "ON" else "OFF"}"
       "-DCMAKE_SKIP_BUILD_RPATH=OFF"
+      "-DgRPC_BUILD_CSHARP_EXT=${if stdenv.hostPlatform.isMusl then "OFF" else "ON"}"
     ];
 
   # CMake creates a build directory by default, this conflicts with the
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index ffb2d294437d..61ee93e8f6b0 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -149,6 +149,9 @@ in {
   gifsicle = super.gifsicle.override {
     static = true;
   };
+  grpc = super.grpc.override {
+    enableShared = false;
+  };
   bzip2 = super.bzip2.override {
     linkStatic = true;
   };
