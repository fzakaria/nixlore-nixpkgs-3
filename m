From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/54] paraview: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:34 +0000
Message-ID: <607221.patch.acb617f9eefa@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/acb617f9eefadb603e3ba376aa90e6a653b70150
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134434.A6zjXAA9RPO3s7t8NHHPFaZ7B42ePrQOArhZ-Pf5CBk@z>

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
