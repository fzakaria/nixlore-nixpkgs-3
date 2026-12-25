From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/54] vtk-dicom: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:43 +0000
Message-ID: <607221.patch.0a3c9b15a58f@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/0a3c9b15a58f9124f2e5d06d47df95d9fe8fc2e9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134443.lk1qTWyD1GRIGGBmxfPSFvGQfsv5Od-MCjebwifAsFA@z>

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
