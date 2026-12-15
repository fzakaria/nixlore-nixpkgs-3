From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] syncthingtray: enable tests in a way that fixes darwin build
Date: Tue, 15 Dec 2026 13:06:02 +0000
Message-ID: <602766.patch.d5587d9d05b6@nixpkgs.nixlore.dev>
In-Reply-To: <602766@nixpkgs.nixlore.dev>
References: <602766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602766/commits/d5587d9d05b65d54b1141ae52d28858d0778683e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c4848f292804c9e6002f852b133b5f5269dd30d)
---
 pkgs/by-name/sy/syncthingtray/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 64f9eb47ba45..ed91a63097cb 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # syncthing server seems to hang on darwin, causing tests to fail.
   doCheck = !stdenv.hostPlatform.isDarwin;
+  checkTarget = "tests test";
   preCheck = ''
     export QT_QPA_PLATFORM=offscreen
     export QT_PLUGIN_PATH="${lib.getBin kdePackages.qtbase}/${kdePackages.qtbase.qtPluginPrefix}"
@@ -91,8 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "QT_PACKAGE_PREFIX" "Qt${lib.versions.major kdePackages.qtbase.version}")
     (lib.cmakeFeature "KF_PACKAGE_PREFIX" "KF${lib.versions.major kdePackages.qtbase.version}")
     (lib.cmakeBool "BUILD_TESTING" (finalAttrs.finalPackage.doCheck or false))
-    # See https://github.com/Martchus/syncthingtray/issues/208
-    (lib.cmakeBool "EXCLUDE_TESTS_FROM_ALL" false)
     (lib.cmakeFeature "AUTOSTART_EXEC_PATH" autostartExecPath)
     # See https://github.com/Martchus/syncthingtray/issues/42
     (lib.cmakeFeature "QT_PLUGIN_DIR" "${placeholder "out"}/${kdePackages.qtbase.qtPluginPrefix}")
