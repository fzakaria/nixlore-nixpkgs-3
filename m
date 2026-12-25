From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/54] catalyst: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:06 +0000
Message-ID: <607221.patch.b8bcd00982d0@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/b8bcd00982d052b86be81660681d18e7a9aeedad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134406.LKL0cjzs7L52rBoG0tvJVXK6qi3LreEvn38DaxD-dZ8@z>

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
