From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] gflags: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 28 Dec 2026 03:20:43 +0000
Message-ID: <608326.patch.023e1502c105@nixpkgs.nixlore.dev>
In-Reply-To: <608326@nixpkgs.nixlore.dev>
References: <608326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608326/commits/023e1502c1055fe23f9a4419829e7bcfb20476a0
X-GitHub-Login: alejandro-angulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228032043.u3Do5v0mQ0WS9KUBQawzG9mCZCGdhIoIcNOJ4fISN-Q@z>

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gf/gflags/package.nix | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gflags/package.nix b/pkgs/by-name/gf/gflags/package.nix
index 0f56fbc821c8..163544d92037 100644
--- a/pkgs/by-name/gf/gflags/package.nix
+++ b/pkgs/by-name/gf/gflags/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  bashNonInteractive,
+  testers,
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
@@ -19,16 +21,34 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [
+    bashNonInteractive
+  ];
+
+  # Upstream forgot to bump the version for 2.3.1
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set (PACKAGE_VERSION     "2.3.0")' 'set (PACKAGE_VERSION     "${finalAttrs.version}")'
+  '';
+
   # This isn't used by the build and breaks the CMake build on case-insensitive filesystems (e.g., on Darwin)
   preConfigure = "rm BUILD";
 
   cmakeFlags = [
-    "-DGFLAGS_BUILD_SHARED_LIBS=${if enableShared then "ON" else "OFF"}"
-    "-DGFLAGS_BUILD_STATIC_LIBS=ON"
+    (lib.cmakeBool "GFLAGS_BUILD_SHARED_LIBS" enableShared)
+    (lib.cmakeBool "GFLAGS_BUILD_STATIC_LIBS" true)
   ];
 
   doCheck = false;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+  };
+
   meta = {
     description = "C++ library that implements commandline flags processing";
     mainProgram = "gflags_completions.sh";
@@ -42,5 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "gflags" ];
+    cmakeConfigModules = [ "gflags" ];
   };
 })
