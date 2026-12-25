From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/53] vtk-dicom: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:43 +0000
Message-ID: <607221.patch.759a042fc297@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/759a042fc297a5b8b5104cc0f6960cb89788bb4b
X-GitHub-Login: SFrijters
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
