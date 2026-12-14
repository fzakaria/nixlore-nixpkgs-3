From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: enable strictDeps, structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Mon, 14 Dec 2026 22:03:11 +0000
Message-ID: <602511.patch.988e5b0d5ab7@nixpkgs.nixlore.dev>
In-Reply-To: <602511@nixpkgs.nixlore.dev>
References: <602511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602511/commits/988e5b0d5ab783b792c28377ff1e7502b0e3d166
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 72605eee52f6..00720c6784c1 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -25,6 +25,7 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   gitUpdater,
   udevCheckHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -62,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     udevCheckHook
   ];
 
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
@@ -180,12 +183,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = gitUpdater {
-    url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git";
+  passthru = {
+    updateScript = gitUpdater {
+      url = "https://git.kernel.org/pub/scm/bluetooth/bluez.git";
+    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     mainProgram = "btinfo";
+    pkgConfigModules = [ "bluez" ];
     inherit (bluez-headers.meta)
       changelog
       description
