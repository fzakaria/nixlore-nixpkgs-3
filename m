From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/54] nanobench: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:28 +0000
Message-ID: <607221.patch.32f2d82b3161@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/32f2d82b316101bf686da348aa8b182161de6dab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134428.-W9fTYgk0Jp9ixP7UVHkSkeVecioq2ZtibM-gJ1cFdk@z>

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
