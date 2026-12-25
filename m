From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/54] plutosvg: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:36 +0000
Message-ID: <607221.patch.8f1350ef76af@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/8f1350ef76af265311348a0b74ac6ec1f8d512c6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134436.y77teaspb0tfb4YdT4ERnbyfhIAEQbbatNvcxXVpK8s@z>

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
