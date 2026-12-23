From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.dbus-mediaplayer: init at 2026.7.0
Date: Wed, 23 Dec 2026 17:37:58 +0000
Message-ID: <606557.patch.83fc10489286@nixpkgs.nixlore.dev>
In-Reply-To: <606557@nixpkgs.nixlore.dev>
References: <606557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606557/commits/83fc10489286291ef21e31a467091628576b93b6
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dbus-mediaplayer/default.nix              | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/dbus-mediaplayer/default.nix

diff --git a/pkgs/development/python-modules/dbus-mediaplayer/default.nix b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
new file mode 100644
index 000000000000..58a18334748b
--- /dev/null
+++ b/pkgs/development/python-modules/dbus-mediaplayer/default.nix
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
+  pname = "dbus-mediaplayer";
+  version = "2026.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bkbilly";
+    repo = "dbus_mediaplayer";
+    tag = finalAttrs.version;
+    hash = "sha256-9T6eiszbBjKwxDS+s3SiCz413a6gS7t6oZzetUyRKxA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jeepney ];
+
+  # Upstream ships no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dbus_mediaplayer" ];
+
+  meta = {
+    description = "Currently playing media using DBus";
+    homepage = "https://github.com/bkbilly/dbus_mediaplayer";
+    changelog = "https://github.com/bkbilly/dbus_mediaplayer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      giggio
+      bkbilly
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f86f2c88950e..799ec1193551 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4298,6 +4298,8 @@ self: super: with self; {
 
   dbus-idle = callPackage ../development/python-modules/dbus-idle { };
 
+  dbus-mediaplayer = callPackage ../development/python-modules/dbus-mediaplayer { };
+
   dbus-next = callPackage ../development/python-modules/dbus-next { };
 
   dbus-python = callPackage ../development/python-modules/dbus-python { inherit (pkgs) dbus; };
