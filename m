From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tomlplusplus: disable examples by default
Date: Fri, 01 Jan 2027 12:59:18 +0000
Message-ID: <610139.patch.491342dbfe4f@nixpkgs.nixlore.dev>
In-Reply-To: <610139@nixpkgs.nixlore.dev>
References: <610139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610139/commits/491342dbfe4f14737434cb70dd7dc78d6ed88538
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces final closure sizes by a bit.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/to/tomlplusplus/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index ddc13ad4f088..eac400b7ae5c 100644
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
