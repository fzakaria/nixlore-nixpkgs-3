From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] plutosvg: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:33:08 +0000
Message-ID: <607759.patch.f3a3c12bb142@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/f3a3c12bb14262782bdf99f21125ab938b08bd33
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plutosvg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plutosvg/package.nix b/pkgs/by-name/pl/plutosvg/package.nix
index 06646aa52a16..d07dba5fdff5 100644
--- a/pkgs/by-name/pl/plutosvg/package.nix
+++ b/pkgs/by-name/pl/plutosvg/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "plutosvg" ];
       versionCheck = true;
     };
   };
@@ -66,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ marcin-serwin ];
     pkgConfigModules = [ "plutosvg" ];
+    cmakeConfigModules = [ "plutosvg" ];
   };
 })
