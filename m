From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.qtile: 0.37.1 -> 0.38.0
Date: Tue, 22 Dec 2026 13:10:49 +0000
Message-ID: <605981.patch.be35a716b874@nixpkgs.nixlore.dev>
In-Reply-To: <605981@nixpkgs.nixlore.dev>
References: <605981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605981/commits/be35a716b874ae7d639ab94988eafc62fffd94f6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile/default.nix          | 47 +++++++------------
 1 file changed, 18 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index c6ace73e8465..9146f9bc958a 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   setuptools,
@@ -49,6 +50,7 @@
   librsvg,
 
   # nativeCheckInputs
+  dbus,
   pytestCheckHook,
   pytest-asyncio,
   pytest-httpbin,
@@ -56,7 +58,6 @@
   pytest-timeout,
   writableTmpDirAsHomeHook,
   anyio,
-  fontconfig,
   gdk-pixbuf,
   gobject-introspection,
   isort,
@@ -72,17 +73,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qtile";
-  version = "0.37.1";
+  version = "0.38.0";
   # nixpkgs-update: no auto update
   # should be updated alongside with `qtile-extras`
 
   pyproject = true;
 
+  disabled = pythonOlder "3.13";
+
   src = fetchFromGitHub {
     owner = "qtile";
     repo = "qtile";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n45e5/XvzKjH/ehatDPA+UWIlaiwSUhYnoPQOb5cLnA=";
+    hash = "sha256-znmGA7e43CNx+drrq0NdybMRQ6nL9WDKP9UFh5qPfXE=";
   };
 
   build-system = [
@@ -105,7 +108,6 @@ buildPythonPackage (finalAttrs: {
 
   pypaBuildFlags = [
     "--config-setting=backend=wayland"
-    "--config-setting=FONTCONFIG=${lib.getLib fontconfig}/lib/libfontconfig.so"
     "--config-setting=GOBJECT=${lib.getLib glib}/lib/libgobject-2.0.so"
     "--config-setting=PANGO=${lib.getLib pango}/lib/libpango-1.0.so"
     "--config-setting=PANGOCAIRO=${lib.getLib pango}/lib/libpangocairo-1.0.so"
@@ -177,30 +179,14 @@ buildPythonPackage (finalAttrs: {
   preCheck = ''
     export PATH=$PATH:$out/bin
   '';
+    substituteInPlace test/widgets/{conftest,test_bluetooth}.py \
+      --replace-fail \
+        "subprocess.run(launcher," \
+        "subprocess.run([launcher, '--config-file=${dbus}/share/dbus-1/session.conf'],"
 
-  disabledTests = [
-    # Client disconnect prematurely
-    "test_repl_server_executes_code"
-    # Import Error
-    "test_init_import_error_no_fallback"
-    # Misising corresponding device (Headphone / BT)
-    "test_defaults[1-x11]"
-    "test_device_actions[1-x11]"
-    "test_adapter_actions[1-x11]"
-    "test_custom_symbols[1-x11-bluetooth_manager0]"
-    "test_default_show_battery[1-x11-bluetooth_manager0]"
-    "test_missing_adapter[1-x11-bluetooth_manager0]"
-    "test_default_text[1-x11-bluetooth_manager0]"
-    "test_default_device[1-x11-bluetooth_manager0]"
-    # Runtime window has not appeared yet
-    "test_statusnotifier_defaults[1-x11]"
-    "test_statusnotifier_defaults_vertical_bar[1-x11]"
-    "test_statusnotifier_icon_size[1-x11-sni_config0]"
-    "test_statusnotifier_left_click[1-x11]"
-    "test_statusnotifier_left_click_vertical_bar[1-x11]"
-    # PermissionError: [Errno 13] Permission denied: '/var'
-    "test_thermal_zone_getting_value"
-  ];
+    substituteInPlace test/widgets/test_thermal_zone.py \
+      --replace-fail "/var/tmp" "$TMPDIR"
+  '';
 
   passthru = {
     tests = {
@@ -214,8 +200,11 @@ buildPythonPackage (finalAttrs: {
   };
 
   postInstall = ''
-    install -Dm644 resources/qtile-generic.desktop $out/share/xsessions/qtile.desktop
-    install -Dm644 resources/qtile-generic.desktop $out/share/wayland-sessions/qtile.desktop
+    install -Dm644 resources/qtile.desktop $out/share/xsessions/qtile.desktop
+    install -Dm644 resources/qtile-wayland.desktop $out/share/wayland-sessions/qtile.desktop
+
+    substituteInPlace $out/share/xsessions/qtile.desktop \
+      --replace-fail "/usr/bin/qtile" "qtile"
   '';
 
   meta = {
