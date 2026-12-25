From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/54] nuspell: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:30 +0000
Message-ID: <607221.patch.8c9efb208f26@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/8c9efb208f267d6ae7f7ced11fca5f86ad82e98e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134430.cFHGe-fdxfby3suT2F7yLc-FTjX7G4dsVouO28qQme8@z>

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
