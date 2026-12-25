From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/54] soqt: use meta.{pkg,cmake}ConfigModules, add test
Date: Fri, 25 Dec 2026 13:44:39 +0000
Message-ID: <607221.patch.1c56228907bd@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/1c56228907bd00fe8623f17d7966e9a8653647ec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134439.AWjatBfvDSX7eTchIPOgxXsZ3px86Gu3GT5RvuYfwo0@z>

---
 pkgs/by-name/so/soqt/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/soqt/package.nix b/pkgs/by-name/so/soqt/package.nix
index 77b4d12ab091..9326b366dbc6 100644
--- a/pkgs/by-name/so/soqt/package.nix
+++ b/pkgs/by-name/so/soqt/package.nix
@@ -35,10 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "soqt" ];
         package = finalAttrs.finalPackage;
         nativeBuildInputs = [ qt6.wrapQtAppsHook ];
       };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
     };
     updateScript = nix-update-script { };
   };
@@ -49,5 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Glue between Coin high-level 3D visualization library and Qt";
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "SoQt" ];
+    cmakeConfigModules = [ "soqt" ];
   };
 })
