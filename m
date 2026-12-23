From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.dbus-networkdevices: init at 2026.7.0
Date: Wed, 23 Dec 2026 17:37:59 +0000
Message-ID: <606557.patch.d5154371cca9@nixpkgs.nixlore.dev>
In-Reply-To: <606557@nixpkgs.nixlore.dev>
References: <606557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606557/commits/d5154371cca9760fd3adb286c4f91c0a2a5c6a6f
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbus-networkdevices/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-networkdevices/default.nix

diff --git a/pkgs/development/python-modules/dbus-networkdevices/default.nix b/pkgs/development/python-modules/dbus-networkdevices/default.nix
new file mode 100644
index 000000000000..20c463f7262c
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-networkdevices/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  jeepney,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dbus-networkdevices";
+  version = "2026.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_networkdevices";
+    tag = finalAttrs.version;
+    hash = "sha256-NSV5RowDHd7EtTajmYs8VpBjI38hD8Fwhfpr1QQ2fbg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dbus_networkdevices" ];
+
+  meta = {
+    description = "Connected network devices using DBus";
+    homepage = "https://github.com/bkbilly/dbus_networkdevices";
+    changelog = "https://github.com/bkbilly/dbus_networkdevices/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 799ec1193551..199a81ea1023 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4300,6 +4300,8 @@ self: super: with self; {
 
   dbus-mediaplayer = callPackage ../development/python-modules/dbus-mediaplayer { };
 
+  dbus-networkdevices = callPackage ../development/python-modules/dbus-networkdevices { };
+
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
