From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/54] hdf5: use meta.{pkg,cmake}ConfigModules, add test, standardize test name
Date: Fri, 25 Dec 2026 13:44:10 +0000
Message-ID: <607221.patch.c01696075edd@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/c01696075edd9a6b5c9de20b6e1946fc91f2ee63
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134410.no3bYvoFqXijjMxMoVxdwKqo6ImjAEGAmM_NHyat31k@z>

---
 pkgs/by-name/hd/hdf5/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 1f42733f6a43..562a27e3bd0e 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -112,12 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = {
-      cmake = testers.hasCmakeConfigModules {
-        package = finalAttrs.finalPackage.dev;
-        moduleNames = [
-          "hdf5"
-        ];
-      };
+      cmake-config = testers.hasCmakeConfigModules { package = finalAttrs.finalPackage.dev; };
+      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage.dev; };
       inherit (python3Packages) xarray;
     };
     inherit
@@ -220,5 +216,14 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     homepage = "https://www.hdfgroup.org/HDF5/";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "hdf5"
+      "hdf5_cpp"
+      "hdf5_hl"
+      "hdf5_hl_cpp"
+    ];
+    cmakeConfigModules = [
+      "hdf5"
+    ];
   };
 })
