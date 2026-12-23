From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.dbus-notification: init at 2026.7.0
Date: Wed, 23 Dec 2026 17:38:00 +0000
Message-ID: <606557.patch.13c03a45b91b@nixpkgs.nixlore.dev>
In-Reply-To: <606557@nixpkgs.nixlore.dev>
References: <606557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606557/commits/13c03a45b91b88371367693d6bd291dcb90273bc
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbus-notification/default.nix             | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-notification/default.nix

diff --git a/pkgs/development/python-modules/dbus-notification/default.nix b/pkgs/development/python-modules/dbus-notification/default.nix
new file mode 100644
index 000000000000..6a9bf08a2f3b
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-notification/default.nix
@@ -0,0 +1,47 @@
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
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dbus-notification";
+  version = "2026.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_notification";
+    tag = finalAttrs.version;
+    hash = "sha256-/lEaaWSqWtWZ1cJKkYQkMBUAw9VaUM+wNzjNHeQGNqU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "dbus_notification" ];
+
+  meta = {
+    description = "Sends notifications using DBus";
+    homepage = "https://github.com/bkbilly/dbus_notification";
+    changelog = "https://github.com/bkbilly/dbus_notification/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 199a81ea1023..25b27bc92aa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4304,6 +4304,8 @@ self: super: with self; {
 
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
+  dbus-notification = callPackage ../development/python-modules/dbus-notification { };
+
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
 
   dbus-python-client-gen = callPackage ../development/python-modules/dbus-python-client-gen { };
