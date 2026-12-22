From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.qtile: tidy up
Date: Tue, 22 Dec 2026 13:10:50 +0000
Message-ID: <605981.patch.facf976d40bf@nixpkgs.nixlore.dev>
In-Reply-To: <605981@nixpkgs.nixlore.dev>
References: <605981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605981/commits/facf976d40bfc2f02e654f6f5e2a9fb3911631b7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile/default.nix          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 9146f9bc958a..c2c59bfe95c2 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -50,6 +50,7 @@
   librsvg,
 
   # nativeCheckInputs
+  addBinToPathHook,
   dbus,
   pytestCheckHook,
   pytest-asyncio,
@@ -99,10 +100,10 @@ buildPythonPackage (finalAttrs: {
   ];
 
   env = {
-    "QTILE_CAIRO_PATH" = "${lib.getDev cairo}/include/cairo";
-    "QTILE_PIXMAN_PATH" = "${lib.getDev pixman}/include/pixman-1";
-    "QTILE_LIBDRM_PATH" = "${lib.getDev libdrm}/include/libdrm";
-    "QTILE_WLROOTS_PATH" =
+    QTILE_CAIRO_PATH = "${lib.getDev cairo}/include/cairo";
+    QTILE_PIXMAN_PATH = "${lib.getDev pixman}/include/pixman-1";
+    QTILE_LIBDRM_PATH = "${lib.getDev libdrm}/include/libdrm";
+    QTILE_WLROOTS_PATH =
       "${lib.getDev wlroots}/include/wlroots-${lib.versions.majorMinor wlroots.version}";
   };
 
@@ -145,7 +146,11 @@ buildPythonPackage (finalAttrs: {
     wayland-protocols
   ];
 
-  pythonImportsCheck = [ "libqtile" ];
+  pythonImportsCheck = [
+    "libqtile"
+    "libqtile.backend.wayland.core"
+    "libqtile.backend.x11.core"
+  ];
 
   checkInputs = [
     gtk3
@@ -155,6 +160,7 @@ buildPythonPackage (finalAttrs: {
   doCheck = false; # The test suite is slow and tends to flaky in hydra jobs
 
   nativeCheckInputs = [
+    addBinToPathHook
     pytestCheckHook
     pytest-asyncio
     pytest-httpbin
@@ -177,8 +183,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   preCheck = ''
-    export PATH=$PATH:$out/bin
-  '';
     substituteInPlace test/widgets/{conftest,test_bluetooth}.py \
       --replace-fail \
         "subprocess.run(launcher," \
@@ -189,6 +193,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   passthru = {
+    providedSessions = [ "qtile" ];
     tests = {
       nixosTestSession = nixosTests.qtile;
       # overridePythonAttrs is not available in finalAttrs.finalPackage
@@ -196,7 +201,6 @@ buildPythonPackage (finalAttrs: {
         doCheck = true;
       });
     };
-    providedSessions = [ "qtile" ];
   };
 
   postInstall = ''
