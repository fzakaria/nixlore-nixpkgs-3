From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.life360: drop
Date: Fri, 25 Dec 2026 01:11:12 +0000
Message-ID: <607097.patch.927e9746cdae@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/927e9746cdaecf32f1068a40d106968636b10903
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/life360/default.nix        | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/life360/default.nix

diff --git a/pkgs/development/python-modules/life360/default.nix b/pkgs/development/python-modules/life360/default.nix
deleted file mode 100644
index 23c65457d11c..000000000000
--- a/pkgs/development/python-modules/life360/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "life360";
-  version = "7.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pnbruckner";
-    repo = "life360";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ySa84lUyx8D7Dgg/hdZ4o/+Znn3CR0O9rdeXBrj/k5U=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "life360" ];
-
-  meta = {
-    description = "Module to interact with Life360";
-    homepage = "https://github.com/pnbruckner/life360";
-    changelog = "https://github.com/pnbruckner/life360/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e7d30402d690..80420c0c6812 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -461,6 +461,7 @@ mapAliases {
   libpurecool = throw "'libpurecool' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   libpyfoscam = throw "libpyfoscam was removed because Home Assistant switched to libpyfoscamcgi"; # added 2025-07-03
   libvirt = libvirt-python; # added 2026-07-20
+  life360 = throw "'life360' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   line_profiler = throw "'line_profiler' has been renamed to/replaced by 'line-profiler'"; # Converted to throw 2025-10-29
   linear-garage-door = throw "'linear-garage-door' has been superseded by 'nice-go'"; # Added 2025-11-16
   linear_operator = throw "'linear_operator' has been renamed to/replaced by 'linear-operator'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c83d3f0bc0c..241e944012f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10072,8 +10072,6 @@ self: super: with self; {
 
   lief = (toPythonModule (pkgs.lief.override { python3 = python; })).py;
 
-  life360 = callPackage ../development/python-modules/life360 { };
-
   lifelines = callPackage ../development/python-modules/lifelines { };
 
   lifx-async = callPackage ../development/python-modules/lifx-async { };
