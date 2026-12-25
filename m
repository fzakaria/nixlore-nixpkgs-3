From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/53] nanobench: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:28 +0000
Message-ID: <607221.patch.d6a4ca89b7df@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/d6a4ca89b7dfece3cb8f82598c3885496f3338c5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanobench/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nanobench/package.nix b/pkgs/by-name/na/nanobench/package.nix
index df6e080050a4..9b5a85c7df57 100644
--- a/pkgs/by-name/na/nanobench/package.nix
+++ b/pkgs/by-name/na/nanobench/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "nanobench" ];
       package = finalAttrs.finalPackage;
     };
     updateScript = nix-update-script { };
@@ -49,5 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mtpham99 ];
+    cmakeConfigModules = [ "nanobench" ];
   };
 })
