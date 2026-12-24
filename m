From: "syhner" <71605633+syhner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinentry_mac: use finalAttrs and add version test
Date: Thu, 24 Dec 2026 14:11:45 +0000
Message-ID: <606934.patch.cd92e98d48bb@nixpkgs.nixlore.dev>
In-Reply-To: <606934@nixpkgs.nixlore.dev>
References: <606934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606934/commits/cd92e98d48bb0f00931c37197ab3554b4f6cfc57
X-GitHub-Login: syhner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinentry_mac/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pinentry_mac/package.nix b/pkgs/by-name/pi/pinentry_mac/package.nix
index c7903f703153..1cdc7aba9e1f 100644
--- a/pkgs/by-name/pi/pinentry_mac/package.nix
+++ b/pkgs/by-name/pi/pinentry_mac/package.nix
@@ -10,9 +10,10 @@
   common-updater-scripts,
   writers,
   re-plistbuddy,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pinentry-mac";
 
   # NOTE: Don't update manually. Use passthru.updateScript on a Mac with XCode
@@ -22,8 +23,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "GPGTools";
     repo = "pinentry";
-    rev = "v${version}";
-    sha256 = "sha256-iVd8Gy8XhQOHCSY7caP2QCgs/MufA+p9RN2pNilrJ9E=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-iVd8Gy8XhQOHCSY7caP2QCgs/MufA+p9RN2pNilrJ9E=";
   };
 
   patches = [
@@ -69,6 +70,9 @@ stdenv.mkDerivation rec {
 
   passthru = {
     binaryPath = "Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac";
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
     updateScript = writers.writeBash "update-pinentry-mac" ''
       set -euxo pipefail
 
@@ -116,4 +120,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.darwin;
     mainProgram = "pinentry-mac";
   };
-}
+})
