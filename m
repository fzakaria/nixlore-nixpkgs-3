From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.apcaccess: drop
Date: Fri, 25 Dec 2026 01:10:43 +0000
Message-ID: <607097.patch.fb461d580776@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/fb461d580776c1de78e246293b68a23e3851b618
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apcaccess/default.nix      | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/apcaccess/default.nix

diff --git a/pkgs/development/python-modules/apcaccess/default.nix b/pkgs/development/python-modules/apcaccess/default.nix
deleted file mode 100644
index 2e14b11b614d..000000000000
--- a/pkgs/development/python-modules/apcaccess/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "apcaccess";
-  version = "0.0.13";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "flyte";
-    repo = "apcaccess";
-    tag = finalAttrs.version;
-    hash = "sha256-XLoNRh6MgXCfRtWD9NpVZSyroW6E9nRYw6Grxa+AQkc=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "setup_requires='pytest-runner'," ""
-  '';
-
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "apcaccess" ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Library offers programmatic access to the status information provided by apcupsd over its Network Information Server";
-    mainProgram = "apcaccess";
-    homepage = "https://github.com/flyte/apcaccess";
-    changelog = "https://github.com/flyte/apcaccess/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ uvnikita ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8ca2eb20031f..5a55717b0c03 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -112,6 +112,7 @@ mapAliases {
   ansiwrap = throw "ansiwrap has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   anthropic_0 = throw "'anthropic_0' was removed because Home Assistant no longer needs it"; # added 2026-11-07
   aocd = throw "'aocd' has been renamed to 'advent-of-code-data'"; # Added 2026-10-10
+  apcaccess = throw "'apcaccess' was removed because Home Assistant now uses 'aioapcaccess'"; # added 2026-12-24
   apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
   APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
   arelle = arelle-release; # added 2026-11-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 985b5a83a1ad..c50b2379f5a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1213,8 +1213,6 @@ self: super: with self; {
 
   apache-tvm-ffi = callPackage ../development/python-modules/apache-tvm-ffi { };
 
-  apcaccess = callPackage ../development/python-modules/apcaccess { };
-
   apex = callPackage ../development/python-modules/apex { };
 
   apeye = callPackage ../development/python-modules/apeye { };
