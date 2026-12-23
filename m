From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.dbus-idle: init at 2026.9.0
Date: Wed, 23 Dec 2026 17:37:57 +0000
Message-ID: <606557.patch.7b52c7f4e7e1@nixpkgs.nixlore.dev>
In-Reply-To: <606557@nixpkgs.nixlore.dev>
References: <606557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606557/commits/7b52c7f4e7e1af0b744f7be53bad8985656308d6
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbus-idle/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-idle/default.nix

diff --git a/pkgs/development/python-modules/dbus-idle/default.nix b/pkgs/development/python-modules/dbus-idle/default.nix
new file mode 100644
index 000000000000..3c7be04b988f
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-idle/default.nix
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
+  pname = "dbus-idle";
+  version = "2026.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_idle";
+    tag = finalAttrs.version;
+    hash = "sha256-0ONEXtITw8DKjngPYvC0kMCK8CVHSOAU85wPMsFPQRs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dbus_idle" ];
+
+  meta = {
+    description = "System idle time using DBus";
+    homepage = "https://github.com/bkbilly/dbus_idle";
+    changelog = "https://github.com/bkbilly/dbus_idle/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..f86f2c88950e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4296,6 +4296,8 @@ self: super: with self; {
 
   dbus-fast = callPackage ../development/python-modules/dbus-fast { };
 
+  dbus-idle = callPackage ../development/python-modules/dbus-idle { };
+
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
