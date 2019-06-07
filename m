From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] clickhouse: enable building on darwin
Date: Fri, 07 Jun 2019 22:52:48 +0000
Message-ID: <62843.patch.5def29954e34@nixpkgs.nixlore.dev>
In-Reply-To: <62843@nixpkgs.nixlore.dev>
References: <62843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62843/commits/5def29954e34faedd190fc3e9beeabaf7014bca9
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this requires a couple of patches but also wants to be built with gcc8,
requiring us to ensure c++ libraries we link to are also built similarly.
---
 pkgs/servers/clickhouse/default.nix | 42 ++++++++++++++++++++++++-----
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index 61476a892d64..34441721a865 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -1,10 +1,27 @@
-{ stdenv, fetchFromGitHub, fetchpatch, cmake, libtool
+{ stdenv, fetchFromGitHub, fetchpatch, cmake, libtool, buildPackages
 , boost, capnproto, cctz, clang-unwrapped, double-conversion, gperftools, icu
 , libcpuid, libxml2, lld, llvm, lz4 , mysql, openssl, poco, re2, rdkafka
 , readline, sparsehash, unixODBC, zstd, ninja, jemalloc, brotli, protobuf, xxHash
 }:
 
-stdenv.mkDerivation rec {
+let
+  # can't link c++ libraries built with clang with code built with gcc, so
+  # need to ensure these have been built with same compiler
+  abiCompat = stdenvA: stdenvB: stdenvA.cc.isGNU == stdenvB.cc.isGNU;
+  cctz' = if (abiCompat stdenv cctz.stdenv) then cctz else (cctz.override { inherit stdenv; });
+  poco' = if (abiCompat stdenv poco.stdenv) then poco else (poco.override { inherit stdenv; });
+  re2' = if (abiCompat stdenv re2.stdenv) then re2 else (re2.override { inherit stdenv; });
+  boost' = if (abiCompat stdenv boost.stdenv) then boost else (boost.override {
+    inherit stdenv buildPackages;
+  });
+  # protobuf does a charming double-callPackage, so we wrap the callPackage it
+  # is handed, giving it one that injects our extra args into calls
+  protobuf' = if (abiCompat stdenv protobuf.stdenv) then protobuf else (protobuf.override (oldAttrs: {
+    callPackage = f: cpArgs: oldAttrs.callPackage f (cpArgs // {
+      inherit stdenv buildPackages;
+    });
+  }));
+in stdenv.mkDerivation rec {
   name = "clickhouse-${version}";
   version = "19.6.2.11";
 
@@ -14,12 +31,25 @@ stdenv.mkDerivation rec {
     rev    = "v${version}-stable";
     sha256 = "0bs38a8dm5x43klx4nc5dwkkxpab12lp2chyvc2y47c75j7rn5d7";
   };
+  patches = stdenv.lib.optionals stdenv.isDarwin [
+    (fetchpatch {
+      name = "darwin-build-fix.patch";
+      url = https://github.com/yandex/ClickHouse/commit/10c349e398111b522c20db3852455d067f7d9471.patch;
+      sha256 = "1y2c5zprlnlihi9437w3fn6c5dx2vhxhm6165njv6k3j0zmmad9h";
+    })
+    (fetchpatch {
+      name = "darwin-build-fix-2.patch";
+      url = https://github.com/yandex/ClickHouse/commit/deddb40bf203bc7ef21b3cb29a858a71992c2937.patch;
+      sha256 = "1ax6h46jmb40rc91vh34179c55nh5xj825gdgz4avawpk608y2yw";
+    })
+  ];
 
   nativeBuildInputs = [ cmake libtool ninja ];
   buildInputs = [
-    boost capnproto cctz clang-unwrapped double-conversion gperftools icu
-    libcpuid libxml2 lld llvm lz4 mysql.connector-c openssl poco re2 rdkafka
-    readline sparsehash unixODBC zstd jemalloc brotli protobuf xxHash
+    gperftools icu capnproto clang-unwrapped double-conversion
+    libcpuid libxml2 lld llvm lz4 mysql.connector-c openssl rdkafka
+    readline sparsehash unixODBC zstd jemalloc brotli xxHash
+    cctz' poco' re2' boost' protobuf'
   ];
 
   cmakeFlags = [
@@ -48,6 +78,6 @@ stdenv.mkDerivation rec {
     description = "Column-oriented database management system";
     license = licenses.asl20;
     maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b46d8c3612ca..f692921bcdda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14133,6 +14133,8 @@ in
   clickhouse = callPackage ../servers/clickhouse {
     # clickhouse doesn't build on llvm8.
     inherit (llvmPackages_7) clang-unwrapped lld llvm;
+    stdenv = gcc8Stdenv;
+    buildPackages = buildPackages // { stdenv = gcc8Stdenv; };
   };
 
   couchdb = callPackage ../servers/http/couchdb {
