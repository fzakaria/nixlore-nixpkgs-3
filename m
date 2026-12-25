From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/54] pagmo2: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:33 +0000
Message-ID: <607221.patch.9f45b644b0e5@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/9f45b644b0e512d899170cf2a534e17f158fd276
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134433.w5PzJ3UKfPwnLlIwiZdELZIWv0wOMc1I9Vc2hgct67g@z>

---
 pkgs/by-name/pa/pagmo2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pagmo2/package.nix b/pkgs/by-name/pa/pagmo2/package.nix
index 8b3b3c19084e..97395eb0c6a1 100644
--- a/pkgs/by-name/pa/pagmo2/package.nix
+++ b/pkgs/by-name/pa/pagmo2/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "pagmo" ];
       package = finalAttrs.finalPackage;
     };
   };
@@ -74,5 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.costrouc ];
+    cmakeConfigModules = [ "pagmo" ];
   };
 })
