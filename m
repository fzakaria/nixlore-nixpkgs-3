From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] cgreen: provide nm using cmake feature
Date: Fri, 18 Dec 2026 23:03:28 +0000
Message-ID: <604439.patch.428eadf49837@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/428eadf49837c68157b9f60831fa3a213bba3d8b
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgreen/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cg/cgreen/package.nix b/pkgs/by-name/cg/cgreen/package.nix
index c330b80adb1e..916dc8925837 100644
--- a/pkgs/by-name/cg/cgreen/package.nix
+++ b/pkgs/by-name/cg/cgreen/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  binutils,
   cmake,
   testers,
 }:
@@ -17,14 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-7wdVMIRLMUopL8cNEtOjpb+Y78kBcR60m4rgJQgjDjg=";
   };
 
-  postPatch = ''
-    for F in tools/discoverer_acceptance_tests.c tools/discoverer.c; do
-      substituteInPlace "$F" --replace "/usr/bin/nm" "nm"
-    done
-  '';
-
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeFeature "NM_EXECUTABLE" (lib.getExe' binutils "nm"))
+  ];
+
   passthru.tests.pkg-config = testers.hasPkgConfigModules {
     package = finalAttrs.finalPackage;
     versionCheck = true;
