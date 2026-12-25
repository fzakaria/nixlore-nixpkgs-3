From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.russound: drop
Date: Fri, 25 Dec 2026 01:11:51 +0000
Message-ID: <607097.patch.05b3e96a286b@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/05b3e96a286bfcab7bc8a6758564b32701a1e491
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/russound/default.nix       | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/russound/default.nix

diff --git a/pkgs/development/python-modules/russound/default.nix b/pkgs/development/python-modules/russound/default.nix
deleted file mode 100644
index 1154fbcc19fa..000000000000
--- a/pkgs/development/python-modules/russound/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "russound";
-  version = "0.1.8";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "laf";
-    repo = "russound";
-    tag = version;
-    hash = "sha256-iAhHOZwgaLhgkN/oW3Oz9bazyoqlP8GIsaXpqyXs3/Y=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # Tests require actual hardware to connect to
-  doCheck = false;
-
-  pythonImportsCheck = [ "russound" ];
-
-  meta = {
-    description = "Python API for select Russound RNET commands to provide Russound support within home-assistant.io";
-    homepage = "https://github.com/laf/russound";
-    changelog = "https://github.com/laf/russound/releases/tag/${version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 83c987c58adf..c0ec0b508152 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -846,6 +846,7 @@ mapAliases {
   ruamel_yaml = throw "'ruamel_yaml' has been renamed to/replaced by 'ruamel-yaml'"; # Converted to throw 2025-10-29
   ruamel_yaml_clib = throw "'ruamel_yaml_clib' has been renamed to/replaced by 'ruamel-yaml-clib'"; # Converted to throw 2025-10-29
   ruffus = throw "'ruffus' has been removed as it was unmaintained and abandoned upstream"; # Added 2026-03-21
+  russound = throw "'russound' was removed because Home Assistant now uses 'aiorussound'"; # added 2026-12-24
   sabyenc3 = throw "'sabyenc3' was removed because its only consumer, SABnzbd, now uses 'sabctools'"; # added 2026-12-21
   sane = python-sane; # added 2026-12-16
   sapi-python-client = throw "'sapi-python-client' has been renamed to/replaced by 'kbcstorage'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 181149c58bcc..c39a9f6a10f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18842,8 +18842,6 @@ self: super: with self; {
 
   runtype = callPackage ../development/python-modules/runtype { };
 
-  russound = callPackage ../development/python-modules/russound { };
-
   rustworkx = callPackage ../development/python-modules/rustworkx { };
 
   ruuvitag-ble = callPackage ../development/python-modules/ruuvitag-ble { };
