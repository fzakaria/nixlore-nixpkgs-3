From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] twolame: add pkgConfigModules and test
Date: Thu, 31 Dec 2026 11:25:43 +0000
Message-ID: <609787.patch.019161f4bc40@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/019161f4bc404224fc006a01c57f63b8a51e9c24
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112543.j-3Af0z2KsZqa9967G8yQKE5Faeh9mHuw67G0ZOvHyc@z>

---
 pkgs/by-name/tw/twolame/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twolame/package.nix b/pkgs/by-name/tw/twolame/package.nix
index 39edfb1d41f3..fd26f3270f0a 100644
--- a/pkgs/by-name/tw/twolame/package.nix
+++ b/pkgs/by-name/tw/twolame/package.nix
@@ -5,9 +5,10 @@
   autoreconfHook,
   pkg-config,
   libsndfile,
+  testers,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
 
   pname = "twolame";
   version = "2017-09-27";
@@ -31,6 +32,11 @@ stdenv.mkDerivation {
 
   doCheck = false; # fails with "../build-scripts/test-driver: line 107: -Mstrict: command not found"
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    version = "0.4.0";
+  };
+
   __structuredAttrs = true;
 
   meta = {
@@ -45,5 +51,6 @@ stdenv.mkDerivation {
     license = lib.licenses.lgpl2Plus;
     platforms = with lib.platforms; unix;
     maintainers = [ ];
+    pkgConfigModules = [ "twolame" ];
   };
-}
+})
