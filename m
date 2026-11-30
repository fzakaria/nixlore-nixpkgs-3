From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatbuffers: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:34:57 +0000
Message-ID: <595444.patch.9c8bbbf13262@nixpkgs.nixlore.dev>
In-Reply-To: <595444@nixpkgs.nixlore.dev>
References: <595444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595444/commits/9c8bbbf132624ea61114ab4b8b9ae8f9b7f61a38
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fl/flatbuffers/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flatbuffers/package.nix b/pkgs/by-name/fl/flatbuffers/package.nix
index 4ab64ae642ab..ba2c2aee4088 100644
--- a/pkgs/by-name/fl/flatbuffers/package.nix
+++ b/pkgs/by-name/fl/flatbuffers/package.nix
@@ -4,16 +4,17 @@
   fetchFromGitHub,
   cmake,
   python3,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "flatbuffers";
   version = "25.12.19";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "flatbuffers";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-I4PthsQOOV8tsi5uRYudyqBPcbE+ZH8Q9j0Ms4HP9Ec=";
   };
 
@@ -23,13 +24,23 @@ stdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
-    "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
+    (lib.cmakeBool "FLATBUFFERS_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "FLATBUFFERS_OSX_BUILD_UNIVERSAL" false)
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   checkTarget = "test";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Memory Efficient Serialization Library";
     longDescription = ''
@@ -43,5 +54,7 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.teh ];
     mainProgram = "flatc";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "flatbuffers" ];
+    cmakeConfigModules = [ "flatbuffers" ];
   };
-}
+})
