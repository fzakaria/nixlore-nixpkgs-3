From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/54] gdcm: add meta.cmakeConfigModules and test
Date: Fri, 25 Dec 2026 13:44:53 +0000
Message-ID: <607221.patch.23c66bf890d9@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/23c66bf890d964e896a861d22b16cfbadbecbc1b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134453.trrJf9bXfdAsZwXSQDllYtTAOOuGscPV3CKgAxPXx2g@z>

---
 pkgs/by-name/gd/gdcm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gd/gdcm/package.nix b/pkgs/by-name/gd/gdcm/package.nix
index 1c59f19ba7eb..119f1aebfc8a 100644
--- a/pkgs/by-name/gd/gdcm/package.nix
+++ b/pkgs/by-name/gd/gdcm/package.nix
@@ -15,6 +15,7 @@
   zlib,
   pkg-config,
   ctestCheckHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -104,6 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
   # note that when the test data is available to the build via `fetchSubmodules = true`,
   # a number of additional but much slower tests are enabled
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage; };
+
   meta = {
     description = "Grassroots cross-platform DICOM implementation";
     longDescription = ''
@@ -117,5 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ bcdarwin ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "GDCM" ];
   };
 })
