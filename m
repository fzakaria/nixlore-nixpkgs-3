From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.python-velbus: drop
Date: Fri, 25 Dec 2026 01:11:43 +0000
Message-ID: <607097.patch.2fc07935b0e2@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/2fc07935b0e25b4e4bdd2a7b07fb010fb09ecc2f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-velbus/default.nix  | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-velbus/default.nix

diff --git a/pkgs/development/python-modules/python-velbus/default.nix b/pkgs/development/python-modules/python-velbus/default.nix
deleted file mode 100644
index b65b7820dc02..000000000000
--- a/pkgs/development/python-modules/python-velbus/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pkg-resources-backport,
-  pyserial,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "python-velbus";
-  version = "2.1.14";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-3eDfXPMO167QI/umLBjlHTBV67XQ8QYkg4EzfrRTw6M=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    pkg-resources-backport
-    pyserial
-  ];
-
-  # Project has not tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "velbus" ];
-
-  meta = {
-    description = "Python library to control the Velbus home automation system";
-    homepage = "https://github.com/thomasdelaet/python-velbus";
-    changelog = "https://github.com/thomasdelaet/python-velbus/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b80fc5e7151c..e494482e3b31 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -777,6 +777,7 @@ mapAliases {
   python-u2flib-server = throw "'python-u2flib-server' has been removed, since it was broken and archived upstream"; # added 2025-11-08
   python-unrar = unrar; # Added 2026-08-25
   python-unshare = throw "python-unshare was removed as unmaintained since 2016"; # added 2025-05-25
+  python-velbus = throw "'python-velbus' was removed because Home Assistant now uses 'velbus-aio'"; # added 2026-12-24
   python-zbar = zbar; # Added 2026-08-08
   python_docs_theme = throw "'python_docs_theme' has been renamed to/replaced by 'python-docs-theme'"; # Converted to throw 2025-10-29
   python_fedora = throw "'python_fedora' has been renamed to/replaced by 'python-fedora'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bfa88ede086..89653778f445 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17609,8 +17609,6 @@ self: super: with self; {
 
   python-vagrant = callPackage ../development/python-modules/python-vagrant { };
 
-  python-velbus = callPackage ../development/python-modules/python-velbus { };
-
   python-vipaccess = callPackage ../development/python-modules/python-vipaccess { };
 
   python-vlc = callPackage ../development/python-modules/python-vlc { };
