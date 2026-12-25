From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/54] parmmg: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:35 +0000
Message-ID: <607221.patch.ac550478b672@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/ac550478b6720292e3644ed8c63fc79edc58a632
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134435.AyBr4DjJVwBaFr_XcCMckiChfk3sJ23rDSd4U7BlD1Y@z>

---
 pkgs/by-name/pa/parmmg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parmmg/package.nix b/pkgs/by-name/pa/parmmg/package.nix
index 9623b341eb53..bbdfd2bce542 100644
--- a/pkgs/by-name/pa/parmmg/package.nix
+++ b/pkgs/by-name/pa/parmmg/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "ParMmg" ];
       package = finalAttrs.finalPackage;
     };
   };
@@ -83,5 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ mkez ];
+    cmakeConfigModules = [ "ParMmg" ];
   };
 })
