From: "comonad" <comonad@a-stable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfreebuds: add darwin support
Date: Sun, 20 Dec 2026 17:22:01 +0000
Message-ID: <605133.patch.05fdbd0b11a2@nixpkgs.nixlore.dev>
In-Reply-To: <605133@nixpkgs.nixlore.dev>
References: <605133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605133/commits/05fdbd0b11a20cde84fcaca4f866d68e9bca9f65
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfreebuds/package.nix | 40 ++++++++++++++----------
 1 file changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/openfreebuds/package.nix b/pkgs/by-name/op/openfreebuds/package.nix
index f0acd45b0c48..9b9550ae01bd 100644
--- a/pkgs/by-name/op/openfreebuds/package.nix
+++ b/pkgs/by-name/op/openfreebuds/package.nix
@@ -1,9 +1,9 @@
 {
-  fetchFromGitHub,
   lib,
+  stdenv,
+  fetchFromGitHub,
   nix-update-script,
   python3Packages,
-  qt6,
   qt6Packages,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     qt6Packages.qttools
   ];
 
-  buildInputs = [ qt6.qtbase ];
+  buildInputs = [ qt6Packages.qtbase ];
 
   nativeCheckInputs = with python3Packages; [
     pytest-asyncio
@@ -43,17 +43,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "openfreebuds/test/test_event_bus.py"
   ];
 
-  dependencies = with python3Packages; [
-    aiocmd
-    aiohttp
-    dbus-next
-    pillow
-    psutil
-    pynput
-    pyqt6
-    pyyaml
-    qasync
-  ];
+  dependencies =
+    with python3Packages;
+    (
+      [
+        aiocmd
+        aiohttp
+        dbus-next
+        pillow
+        psutil
+        pynput
+        pyqt6
+        pyyaml
+        qasync
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        pyobjc-framework-CoreBluetooth
+        pyobjc-framework-ApplicationServices
+      ]
+    );
 
   preBuild = ''
     find openfreebuds_qt/designer -name "*.ui" | while read ui_file; do
@@ -77,10 +85,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/melianmiko/OpenFreebuds/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    description = "Open source app for HUAWEI FreeBuds (Linux + Windows)";
+    description = "Open source app for HUAWEI FreeBuds";
     homepage = "https://github.com/melianmiko/OpenFreebuds";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.znaniye ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
