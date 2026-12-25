From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.pyclimacell: drop
Date: Fri, 25 Dec 2026 01:11:26 +0000
Message-ID: <607097.patch.62f89b667bb9@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/62f89b667bb9827ad19c9d4397f5bd649b61aa52
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyclimacell/default.nix    | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyclimacell/default.nix

diff --git a/pkgs/development/python-modules/pyclimacell/default.nix b/pkgs/development/python-modules/pyclimacell/default.nix
deleted file mode 100644
index 0d7dd2ff36c2..000000000000
--- a/pkgs/development/python-modules/pyclimacell/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  pytz,
-}:
-
-buildPythonPackage rec {
-  pname = "pyclimacell";
-  version = "0.18.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "raman325";
-    repo = "pyclimacell";
-    rev = "v${version}";
-    hash = "sha256-jWHjnebg4Aar48gid7bB7XYXOQtSqbmVmASsZd0YoPc=";
-  };
-
-  propagatedBuildInputs = [
-    aiohttp
-    pytz
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "pyclimacell" ];
-
-  meta = {
-    description = "Python client for ClimaCell API";
-    homepage = "https://github.com/raman325/pyclimacell";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 05ab1445e807..acfaaafe1f25 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -647,6 +647,7 @@ mapAliases {
   pybox2d = box2d; # added 2026-11-25
   pycategories = throw "'pycategories' has been removed as it was broken and unmaintained"; # added 2025-11-08
   PyChromecast = throw "'PyChromecast' has been renamed to/replaced by 'pychromecast'"; # Converted to throw 2025-10-29
+  pyclimacell = throw "'pyclimacell' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   pycrc = throw "'pycrc' has been removed because its source is unavailable"; # Added 2025-12-22
   pycxx = cxx; # Added 2026-10-31
   pydevccu = throw "'pydevccu' has been removed because aiohomematic replaced it with 'godevccu'"; # added 2026-11-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c76ab5a00d38..89cf0fe42b40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14942,8 +14942,6 @@ self: super: with self; {
 
   pyclibrary = callPackage ../development/python-modules/pyclibrary { };
 
-  pyclimacell = callPackage ../development/python-modules/pyclimacell { };
-
   pyclip = callPackage ../development/python-modules/pyclip { };
 
   pyclipper = callPackage ../development/python-modules/pyclipper { };
