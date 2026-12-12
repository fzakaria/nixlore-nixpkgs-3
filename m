From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioredis: drop
Date: Sat, 12 Dec 2026 11:56:35 +0000
Message-ID: <601290.patch.ea187a62d1dc@nixpkgs.nixlore.dev>
In-Reply-To: <601290@nixpkgs.nixlore.dev>
References: <601290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601290/commits/ea187a62d1dc8e3231fbca838fd3602cc7a5f3d6
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioredis/default.nix       | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aioredis/default.nix

diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
deleted file mode 100644
index f70e9658d03e..000000000000
--- a/pkgs/development/python-modules/aioredis/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchpatch,
-  fetchPypi,
-  setuptools,
-  async-timeout,
-  typing-extensions,
-  hiredis,
-  isPyPy,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "aioredis";
-  version = "2.0.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-6qUar5k/LXH1S3BSfEQEN7plNAWIr+t4bNh8Vcic2Y4=";
-  };
-
-  patches = [
-    # https://github.com/aio-libs-abandoned/aioredis-py/pull/1490
-    (fetchpatch {
-      name = "python-3.11-compatibility.patch";
-      url = "https://github.com/aio-libs-abandoned/aioredis-py/commit/1b951502dc8f149fa66beafeea40c782f1c5c1d3.patch";
-      hash = "sha256-EqkiYktxISg0Rv4ShXOksGvuUyljPxjJsfNOVaaax2o=";
-      includes = [ "aioredis/exceptions.py" ];
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    async-timeout
-    typing-extensions
-  ]
-  ++ lib.optional (!isPyPy) hiredis;
-
-  # Wants to run redis-server, hardcoded FHS paths, too much trouble.
-  doCheck = false;
-
-  meta = {
-    description = "Asyncio (PEP 3156) Redis client library";
-    homepage = "https://github.com/aio-libs-abandoned/aioredis-py";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 260c6850c7b8..4e139b3b8804 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -85,6 +85,7 @@ mapAliases {
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
+  aioredis = throw "'aioredis' was removed because it was archived upstream; use 'redis' instead"; # Added 2026-12-12
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
   aiosenz = throw "aiosenz was removed because Home Assistant switched to pysenz"; # added 2025-12-29
   aioshutil = throw "'aioshutil' was removed because uiprotect no longer depends on it"; # added 2026-02-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1c43a826251..220c96067364 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -534,8 +534,6 @@ self: super: with self; {
 
   aiorecollect = callPackage ../development/python-modules/aiorecollect { };
 
-  aioredis = callPackage ../development/python-modules/aioredis { };
-
   aioresponses = callPackage ../development/python-modules/aioresponses { };
 
   aioridwell = callPackage ../development/python-modules/aioridwell { };
