From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] paraview: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:33:06 +0000
Message-ID: <607759.patch.17cc87da32b1@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/17cc87da32b147eb343f5e6d94c7f19c96f11df6
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paraview/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 6046db5170e9..936a8dfe770d 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "ParaView" ];
 
       package = finalAttrs.finalPackage;
 
@@ -131,5 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
       guibert
       qbisi
     ];
+    cmakeConfigModules = [ "ParaView" ];
   };
 })
