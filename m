From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snagboot-cli: init at 3.1.0
Date: Sat, 26 Dec 2026 17:06:19 +0000
Message-ID: <607702.patch.6302e38d6470@nixpkgs.nixlore.dev>
In-Reply-To: <607702@nixpkgs.nixlore.dev>
References: <607702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607702/commits/6302e38d647062fd29e10c2afa0840efe05120a0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The snagfactory GUI needs PySide6 and the Qt QML modules. This makes
the snagboot closure grow from 224 MiB to 1.9 GiB. Users who only need
snagrecover and snagflash do not need this.

Add a withGui option to snagboot (default true). When it is false, the
package does not depend on PySide6 and Qt, does not wrap the programs
with the Qt environment, and does not install snagfactory.

Add snagboot-cli as snagboot with withGui = false, so both packages use
one definition.

Use finalAttrs.finalPackage in passthru.tests.version, so that each
variant tests its own output.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a82be04ef12e900e04715023bcf3c03e7d0d0e2d)
---
 pkgs/by-name/sn/snagboot-cli/package.nix |  7 +++
 pkgs/by-name/sn/snagboot/package.nix     | 75 ++++++++++++++----------
 2 files changed, 50 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/sn/snagboot-cli/package.nix

diff --git a/pkgs/by-name/sn/snagboot-cli/package.nix b/pkgs/by-name/sn/snagboot-cli/package.nix
new file mode 100644
index 000000000000..17ad898b1812
--- /dev/null
+++ b/pkgs/by-name/sn/snagboot-cli/package.nix
@@ -0,0 +1,7 @@
+{
+  snagboot,
+}:
+
+snagboot.override {
+  withGui = false;
+}
diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
index a6e9a17bafca..e99bed2642c4 100644
--- a/pkgs/by-name/sn/snagboot/package.nix
+++ b/pkgs/by-name/sn/snagboot/package.nix
@@ -4,10 +4,10 @@
   fetchFromGitHub,
   python3Packages,
   qt6,
-  snagboot,
   testers,
   gitUpdater,
   udevCheckHook,
+  withGui ? true,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -31,35 +31,42 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    qt6.wrapQtAppsHook
     udevCheckHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtdeclarative
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qt6.qtwayland
+  ++ lib.optionals withGui [
+    qt6.wrapQtAppsHook
   ];
 
-  dependencies = with python3Packages; [
-    pyyaml
-    pyusb
-    pyserial
-    tftpy
-    crccheck
-    libfdt
-    packaging
-    pyside6
-    xmodem
-  ];
+  buildInputs =
+    lib.optionals withGui [
+      qt6.qtbase
+      qt6.qtdeclarative
+    ]
+    ++ lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+      qt6.qtwayland
+    ];
+
+  dependencies =
+    with python3Packages;
+    [
+      pyyaml
+      pyusb
+      pyserial
+      tftpy
+      crccheck
+      libfdt
+      packaging
+      xmodem
+    ]
+    ++ lib.optionals withGui [
+      pyside6
+    ];
 
   pythonRemoveDeps = [ "pylibfdt" ];
 
   dontWrapQtApps = true;
 
-  preFixup = ''
+  preFixup = lib.optionalString withGui ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
@@ -78,16 +85,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "snagflash"
   ];
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    rules="src/snagrecover/50-snagboot.rules"
-    if [ ! -f "$rules" ]; then
-        echo "$rules is missing, must update the Nix file."
-        exit 1
-    fi
-
-    mkdir -p "$out/lib/udev/rules.d"
-    cp "$rules" "$out/lib/udev/rules.d/50-snagboot.rules"
-  '';
+  postInstall =
+    lib.optionalString (!withGui) ''
+      rm $out/bin/snagfactory
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      rules="src/snagrecover/50-snagboot.rules"
+      if [ ! -f "$rules" ]; then
+          echo "$rules is missing, must update the Nix file."
+          exit 1
+      fi
+
+      mkdir -p "$out/lib/udev/rules.d"
+      cp "$rules" "$out/lib/udev/rules.d/50-snagboot.rules"
+    '';
 
   passthru = {
     updateScript = gitUpdater {
@@ -96,7 +107,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     };
 
     tests.version = testers.testVersion {
-      package = snagboot;
+      package = finalAttrs.finalPackage;
       command = "snagrecover --version";
       version = "v${finalAttrs.version}";
     };
