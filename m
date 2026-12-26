From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] catalyst: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:32:38 +0000
Message-ID: <607759.patch.e88da641e9e0@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/e88da641e9e0a2667456680929dd444c5147835e
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catalyst/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catalyst/package.nix b/pkgs/by-name/ca/catalyst/package.nix
index 66bf23b3947b..3bf6a6cc5bbe 100644
--- a/pkgs/by-name/ca/catalyst/package.nix
+++ b/pkgs/by-name/ca/catalyst/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "catalyst" ];
       package = finalAttrs.finalPackage;
     };
     serial = catalyst.override { mpiSupport = false; };
@@ -102,5 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ qbisi ];
     platforms = lib.platforms.unix;
+    cmakeConfigModules = [ "catalyst" ];
   };
 })
