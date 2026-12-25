From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/54] liblzf: use meta.cmakeConfigModules, standardize test names
Date: Fri, 25 Dec 2026 13:44:17 +0000
Message-ID: <607221.patch.3dc69f2107ce@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/3dc69f2107ce967f07bb7578e356fbd3b315782b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134417.l6L_X1iGa566dTF0PlXR4D3MFxairx9dg6pgG4DhIDc@z>

---
 pkgs/by-name/li/liblzf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index 46c75dbd7124..e46ee03ae4cb 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -81,12 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests = {
-    cmakeConfigTest = testers.hasCmakeConfigModules {
+    cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
-      moduleNames = [ "liblzf" ];
     };
 
-    pkgConfigTest = testers.hasPkgConfigModules {
+    pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       versionCheck = true;
     };
@@ -157,5 +156,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "liblzf" ];
+    cmakeConfigModules = [ "liblzf" ];
   };
 })
