From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cgreen: provide nm using cmake feature
Date: Thu, 17 Dec 2026 22:24:49 +0000
Message-ID: <603975.patch.ec32202a8e22@nixpkgs.nixlore.dev>
In-Reply-To: <603975@nixpkgs.nixlore.dev>
References: <603975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603975/commits/ec32202a8e227da1edd95c912c969d6cc5a29fe4
X-GitHub-Login: Sigmanificient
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
