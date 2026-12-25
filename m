From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/54] nuspell: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:30 +0000
Message-ID: <607221.patch.003a231cd33a@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/003a231cd33a23c3f311246cd0381558d87bce28
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134430.XHgb6Dy5xA44xSTJUY19xSXJ4cqWA3nOyozN8LNfJgg@z>

---
 pkgs/by-name/nu/nuspell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuspell/package.nix b/pkgs/by-name/nu/nuspell/package.nix
index 04c3ddd2a2b1..9c21a2fa6174 100644
--- a/pkgs/by-name/nu/nuspell/package.nix
+++ b/pkgs/by-name/nu/nuspell/package.nix
@@ -61,8 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
-      cmake = testers.hasCmakeConfigModules {
-        moduleNames = [ "Nuspell" ];
+      cmake-config = testers.hasCmakeConfigModules {
         package = finalAttrs.finalPackage;
         version = finalAttrs.version;
         versionCheck = true;
@@ -74,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free and open source C++ spell checking library";
     mainProgram = "nuspell";
     pkgConfigModules = [ "nuspell" ];
+    cmakeConfigModules = [ "Nuspell" ];
     homepage = "https://nuspell.github.io/";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ fpletz ];
