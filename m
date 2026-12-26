From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] nuspell: use meta.cmakeConfigModules
Date: Sat, 26 Dec 2026 20:33:02 +0000
Message-ID: <607759.patch.903670210c57@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/903670210c57ec29c827dc58a357824fe1a66190
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
