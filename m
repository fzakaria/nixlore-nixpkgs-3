From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/54] plutovg: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:37 +0000
Message-ID: <607221.patch.672d11ae8914@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/672d11ae891466e1fb4cf53d286f577cfa404264
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134437.J25BapZVkex1L0PN0tkeW7YrCZ5ujOTVlhbvbvB8XQM@z>

---
 pkgs/by-name/pl/plutovg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plutovg/package.nix b/pkgs/by-name/pl/plutovg/package.nix
index e4c2cdb7f16e..3a310794a790 100644
--- a/pkgs/by-name/pl/plutovg/package.nix
+++ b/pkgs/by-name/pl/plutovg/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     };
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "plutovg" ];
       versionCheck = true;
     };
   };
@@ -50,5 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.eymeric ];
     pkgConfigModules = [ "plutovg" ];
+    cmakeConfigModules = [ "plutovg" ];
   };
 })
