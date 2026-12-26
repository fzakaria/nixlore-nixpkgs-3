From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] vtk-dicom: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:33:15 +0000
Message-ID: <607759.patch.30c252bdf0e3@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/30c252bdf0e352a4b175cb853e4de6b227867aee
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtk-dicom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vt/vtk-dicom/package.nix b/pkgs/by-name/vt/vtk-dicom/package.nix
index dd49a48acc8b..bee58c198de6 100644
--- a/pkgs/by-name/vt/vtk-dicom/package.nix
+++ b/pkgs/by-name/vt/vtk-dicom/package.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "DICOM" ];
       package = finalAttrs.finalPackage;
     };
   };
@@ -63,5 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
       bcdarwin
     ];
     platforms = lib.platforms.unix;
+    cmakeConfigModules = [ "DICOM" ];
   };
 })
