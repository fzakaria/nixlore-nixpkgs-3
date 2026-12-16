From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crc32c: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 18:13:29 +0000
Message-ID: <603318.patch.73b41fc40254@nixpkgs.nixlore.dev>
In-Reply-To: <603318@nixpkgs.nixlore.dev>
References: <603318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603318/commits/73b41fc40254c4085eb200c0ed04ed6f036e8448
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crc32c/package.nix | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cr/crc32c/package.nix b/pkgs/by-name/cr/crc32c/package.nix
index 9ce129241719..d062b54be420 100644
--- a/pkgs/by-name/cr/crc32c/package.nix
+++ b/pkgs/by-name/cr/crc32c/package.nix
@@ -6,6 +6,7 @@
   cmake,
   gflags,
   staticOnly ? stdenv.hostPlatform.isStatic,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,18 +33,21 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ gflags ];
 
-  env.NIX_CFLAGS_COMPILE =
-    lib.optionalString stdenv.hostPlatform.isAarch64 "-march=armv8-a+crc"
+  strictDeps = true;
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optional stdenv.hostPlatform.isAarch64 "-march=armv8-a+crc"
     # TODO: probably fixed for version > 1.1.2
-    + lib.optionalString stdenv.cc.isClang " -Wno-error=character-conversion";
+    ++ lib.optional stdenv.cc.isClang "-Wno-error=character-conversion"
+  );
 
   cmakeFlags = [
-    "-DCRC32C_INSTALL=1"
-    "-DCRC32C_BUILD_TESTS=1"
-    "-DCRC32C_BUILD_BENCHMARKS=0"
-    "-DCRC32C_USE_GLOG=0"
-    "-DINSTALL_GTEST=0"
-    "-DBUILD_SHARED_LIBS=${if staticOnly then "0" else "1"}"
+    (lib.cmakeBool "CRC32C_INSTALL" true)
+    (lib.cmakeBool "CRC32C_BUILD_TESTS" finalAttrs.finalPackage.doInstallCheck)
+    (lib.cmakeBool "CRC32C_BUILD_BENCHMARKS" false)
+    (lib.cmakeBool "CRC32C_USE_GLOG" false)
+    (lib.cmakeBool "INSTALL_GTEST" false)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!staticOnly))
   ];
 
   doCheck = false;
@@ -64,10 +68,17 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/google/crc32c";
     description = "CRC32C implementation with support for CPU-specific acceleration instructions";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ cpcloud ];
+    cmakeConfigModules = [ "Crc32c" ];
   };
 })
