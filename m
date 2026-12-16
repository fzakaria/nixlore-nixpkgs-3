From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] apache-orc: move env variables into cmakeFlags
Date: Wed, 16 Dec 2026 19:44:55 +0000
Message-ID: <603380.patch.b1db15cdc59c@nixpkgs.nixlore.dev>
In-Reply-To: <603380@nixpkgs.nixlore.dev>
References: <603380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603380/commits/b1db15cdc59c730f14a1747544333c76729089c1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems a bit cleaner.
---
 pkgs/by-name/ap/apache-orc/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 5c7dbbe252d9..5c4bc99070e7 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -70,6 +70,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_JAVA" false)
     (lib.cmakeBool "STOP_BUILD_ON_WARNING" false)
     (lib.cmakeBool "INSTALL_VENDORED_LIBS" false)
+    (lib.cmakeFeature "GTEST_HOME" "${gtest.dev}")
+    (lib.cmakeFeature "LZ4_HOME" "${lz4}")
+    (lib.cmakeFeature "PROTOBUF_HOME" "${protobuf'.full}") # Configure script expects to find both executables and headers at this path.
+    (lib.cmakeFeature "SNAPPY_HOME" "${snappy.dev}")
+    (lib.cmakeFeature "ZLIB_HOME" "${zlib.dev}")
+    (lib.cmakeFeature "ZSTD_HOME" "${zstd.dev}")
   ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     # Fix (RiscV) cross-compilation
@@ -79,15 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-unused-parameter")
   ];
 
-  env = {
-    GTEST_HOME = gtest.dev;
-    LZ4_HOME = lz4;
-    ORC_FORMAT_URL = orc-format;
-    PROTOBUF_HOME = protobuf'.full; # Configure script expects to find both executables and headers at this path.
-    SNAPPY_HOME = snappy.dev;
-    ZLIB_HOME = zlib.dev;
-    ZSTD_HOME = zstd.dev;
-  };
+  env.ORC_FORMAT_URL = orc-format;
 
   __structuredAttrs = true;
 
