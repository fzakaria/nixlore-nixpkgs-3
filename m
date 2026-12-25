From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/54] plutosvg: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:36 +0000
Message-ID: <607221.patch.265b943cb53c@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/265b943cb53c9c282a42e113d729d43bed90896d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134436.1CHn0zD4ZNYx8cRkwfEItj3oZvGnjps6TR1RU94Ig4o@z>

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
