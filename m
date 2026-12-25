From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/54] vtk: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:52 +0000
Message-ID: <607221.patch.49542f023df5@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/49542f023df5dfb0bc75c910ddc7cd216de04986
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134452.ZKJswOWh2n7ZgL_a9iyWFk5JMwOpHgkDWEGv-FhErE8@z>

---
 pkgs/development/libraries/vtk/generic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6d1c19664819..8e8cf4acbb2a 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -337,10 +337,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     tests = {
       cmake-config = testers.hasCmakeConfigModules {
-        moduleNames = [ "VTK" ];
-
         package = finalAttrs.finalPackage;
-
         nativeBuildInputs = lib.optionals withQt6 [
           qt6.wrapQtAppsHook
         ];
@@ -357,5 +354,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ qbisi ];
     platforms = lib.platforms.unix;
+    cmakeConfigModules = [ "VTK" ];
   };
 })
