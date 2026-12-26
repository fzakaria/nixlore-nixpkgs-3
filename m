From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snagboot: 2.4 -> 3.1.0
Date: Sat, 26 Dec 2026 17:06:18 +0000
Message-ID: <607702.patch.15bef761af84@nixpkgs.nixlore.dev>
In-Reply-To: <607702@nixpkgs.nixlore.dev>
References: <607702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607702/commits/15bef761af84a0ca13ba1a6f8bb471e2a591ddb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/bootlin/snagboot/releases/tag/v3.0
https://github.com/bootlin/snagboot/releases/tag/v3.0.1
https://github.com/bootlin/snagboot/releases/tag/v3.1.0
Diff: https://github.com/bootlin/snagboot/compare/v2.4...v3.1.0

Version 2.4 does not build on master and release-26.11. The runtime
dependency check cannot find pylibfdt, because python3Packages.libfdt
does not install dist-info metadata. Relaxing the version does not
solve this. Remove pylibfdt from the metadata. libfdt stays in the
dependencies.

Upstream does not declare swig as a dependency. Remove the obsolete
pythonRemoveDeps entry.

Snagfactory now uses PySide6 and QML instead of Kivy. The gui extra
was optional, so the installed snagfactory program did not start. Even
with pyside6 present, it failed because the QtQuick QML modules were
not found. Make pyside6 a dependency and wrap the programs with the Qt
environment (qtbase, qtdeclarative and, on Linux, qtwayland), so that
snagfactory works.

At import time, snagfactory reads gui-requirements.txt and checks each
item with importlib.metadata. The nixpkgs pyside6 package also contains
the Essentials modules, but it does not supply PySide6_Essentials
metadata. Delete this line in postPatch.

Run the upstream unit tests with pytestCheckHook, including the new
TH1520 recovery test, and add pythonImportsCheck.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit b4bf8415de236f5033a497519306d06a3dc824ac)
---
 pkgs/by-name/sn/snagboot/package.nix | 49 +++++++++++++++++++++-------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
index 19b935f1787e..a6e9a17bafca 100644
--- a/pkgs/by-name/sn/snagboot/package.nix
+++ b/pkgs/by-name/sn/snagboot/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   python3Packages,
+  qt6,
   snagboot,
   testers,
   gitUpdater,
@@ -11,28 +12,37 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "snagboot";
-  version = "2.4";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bootlin";
     repo = "snagboot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZjN4k5prOoEdAT4z37XiHdnUgLsz3zeR3+0zxY+2420=";
+    hash = "sha256-5IHUiTLbWOxq3III/ToBabW9PLvngdZ+X+5i9c33ZlA=";
   };
 
+  postPatch = ''
+    sed -i '/^PySide6_\(Addons\|Essentials\) /d' src/snagfactory/gui-requirements.txt
+  '';
+
   build-system = with python3Packages; [
     setuptools
   ];
 
-  pythonRemoveDeps = [
-    "swig"
-  ];
-
   nativeBuildInputs = [
+    qt6.wrapQtAppsHook
     udevCheckHook
   ];
 
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qt6.qtwayland
+  ];
+
   dependencies = with python3Packages; [
     pyyaml
     pyusb
@@ -40,16 +50,33 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tftpy
     crccheck
     libfdt
-    # swig
     packaging
+    pyside6
     xmodem
   ];
 
-  pythonRelaxDeps = [ "pylibfdt" ];
+  pythonRemoveDeps = [ "pylibfdt" ];
 
-  optional-dependencies = with python3Packages; {
-    gui = [ kivy ];
-  };
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests/fastboot_uboot.py"
+    "tests/protocols_fastboot.py"
+    "tests/recovery_th1520.py"
+  ];
+
+  pythonImportsCheck = [
+    "snagrecover"
+    "snagflash"
+  ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     rules="src/snagrecover/50-snagboot.rules"
