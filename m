From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.aiopylgtv: drop
Date: Fri, 25 Dec 2026 01:10:41 +0000
Message-ID: <607097.patch.d2675c19655a@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/d2675c19655a707ac0c965d6eb10e0595203a9e4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiopylgtv/default.nix      | 42 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiopylgtv/default.nix

diff --git a/pkgs/development/python-modules/aiopylgtv/default.nix b/pkgs/development/python-modules/aiopylgtv/default.nix
deleted file mode 100644
index 3387e47afa93..000000000000
--- a/pkgs/development/python-modules/aiopylgtv/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  numpy,
-  setuptools,
-  sqlitedict,
-  websockets,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "aiopylgtv";
-  version = "0.4.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bendavid";
-    repo = "aiopylgtv";
-    tag = finalAttrs.version;
-    hash = "sha256-NkWJGy5QUrhpbARoscrXy/ilCjAz01YxeVTH0I+IjNM=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    numpy
-    sqlitedict
-    websockets
-  ];
-
-  # Project has no tests
-  doCheck = false;
-  pythonImportsCheck = [ "aiopylgtv" ];
-
-  meta = {
-    description = "Python library to control webOS based LG TV units";
-    mainProgram = "aiopylgtvcommand";
-    homepage = "https://github.com/bendavid/aiopylgtv";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2cb723465468..c528d15496a4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -93,6 +93,7 @@ mapAliases {
   aiooncue = throw "'aiooncue' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aiopvpc = throw "'aiopvpc' was removed because Home Assistant now uses 'esios-api'"; # added 2026-12-24
+  aiopylgtv = throw "'aiopylgtv' was removed because Home Assistant now uses 'aiowebostv'"; # added 2026-12-24
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 788449acf385..693652d56f1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -506,8 +506,6 @@ self: super: with self; {
 
   aiopyarr = callPackage ../development/python-modules/aiopyarr { };
 
-  aiopylgtv = callPackage ../development/python-modules/aiopylgtv { };
-
   aioqsw = callPackage ../development/python-modules/aioqsw { };
 
   aioquic = callPackage ../development/python-modules/aioquic { };
