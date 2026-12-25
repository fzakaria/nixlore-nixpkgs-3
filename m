From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.aladdin-connect: drop
Date: Fri, 25 Dec 2026 01:10:42 +0000
Message-ID: <607097.patch.6b8daef64c5b@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/6b8daef64c5b426df932a21dc2dc138c049febf4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aladdin-connect/default.nix               | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aladdin-connect/default.nix

diff --git a/pkgs/development/python-modules/aladdin-connect/default.nix b/pkgs/development/python-modules/aladdin-connect/default.nix
deleted file mode 100644
index c02a12c68ee9..000000000000
--- a/pkgs/development/python-modules/aladdin-connect/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  requests,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "aladdin-connect";
-  version = "0.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "shoejosh";
-    repo = "aladdin-connect";
-    tag = finalAttrs.version;
-    hash = "sha256-kLvMpSGa5WyDOH3ejAJyFGsB9IiMXp+nvVxM/ZkxyFw=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "aladdin_connect" ];
-
-  meta = {
-    description = "Python library for interacting with Genie Aladdin Connect devices";
-    homepage = "https://github.com/shoejosh/aladdin-connect";
-    changelog = "https://github.com/shoejosh/aladdin-connect/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c528d15496a4..8ca2eb20031f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -100,6 +100,7 @@ mapAliases {
   aioshutil = throw "'aioshutil' was removed because uiprotect no longer depends on it"; # added 2026-02-16
   aioxmpp = throw "'aioxmpp' was removed because it depends on aiosasl, which is abandoned and does not work on modern Python versions."; # Added 2026-06-28
   aiscot = throw "'aiscot' was removed because its source is unavailable"; # added 2026-11-27
+  aladdin-connect = throw "'aladdin-connect' was removed because Home Assistant now uses 'genie-partner-sdk'"; # added 2026-12-24
   albumentations = throw "'albumentations' was removed because it is unmaintained since 2025. You may now use albumentationsx"; # added 2026-07-18
   amazon-kclpy = throw "amazon-kclpy has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   amazon_kclpy = throw "'amazon_kclpy' has been renamed to/replaced by 'amazon-kclpy'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 693652d56f1d..985b5a83a1ad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -676,8 +676,6 @@ self: super: with self; {
 
   alabaster = callPackage ../development/python-modules/alabaster { };
 
-  aladdin-connect = callPackage ../development/python-modules/aladdin-connect { };
-
   alarmdecoder = callPackage ../development/python-modules/alarmdecoder { };
 
   albucore = callPackage ../development/python-modules/albucore { };
