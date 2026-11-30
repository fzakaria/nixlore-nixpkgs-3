From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gflags: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:04:35 +0000
Message-ID: <595423.patch.fde0ab39d98f@nixpkgs.nixlore.dev>
In-Reply-To: <595423@nixpkgs.nixlore.dev>
References: <595423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595423/commits/fde0ab39d98fd3702bf95cad5443776b208e01ae
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gf/gflags/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gflags/package.nix b/pkgs/by-name/gf/gflags/package.nix
index 0f56fbc821c8..627ddceed328 100644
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
 
@@ -19,16 +21,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) [ bashNonInteractive ];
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
@@ -42,5 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "gflags" ];
+    cmakeConfigModules = [ "gflags" ];
   };
 })
