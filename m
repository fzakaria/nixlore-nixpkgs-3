From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tomlplusplus: split outputs and disable examples by default
Date: Fri, 01 Jan 2027 12:59:18 +0000
Message-ID: <610139.patch.73254fc93475@nixpkgs.nixlore.dev>
In-Reply-To: <610139@nixpkgs.nixlore.dev>
References: <610139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610139/commits/73254fc934751362411c7904503fc81e87e93e46
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces final closure sizes by a bit.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/to/tomlplusplus/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index ddc13ad4f088..1e84d5d5247f 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   stdenv,
   testers,
+  buildExamples ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    (lib.mesonBool "build_examples" true)
+    (lib.mesonBool "build_examples" buildExamples)
     (lib.mesonBool "build_lib" true) # build_tests and build_examples already imply build_lib
     (lib.mesonBool "build_tests" finalAttrs.finalPackage.doCheck)
   ];
@@ -47,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
   # libc++abi: terminating due to uncaught exception of type std::runtime_error: collate_byname<char>::collate_byname failed to construct for
   doCheck = stdenv.hostPlatform.isGnu;
 
+  outputs = [ "out" "dev" ] ++ lib.optionals buildExamples [ "bin" ];
+
   passthru = {
     updateScript = nix-update-script { };
     tests.pkg-config = testers.hasPkgConfigModules {
