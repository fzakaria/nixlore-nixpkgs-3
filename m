From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.aiolifx-connection: drop
Date: Fri, 25 Dec 2026 01:10:35 +0000
Message-ID: <607097.patch.1ae09dbd1da2@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/1ae09dbd1da2480414a0d433f75a2a849b496f6a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiolifx-connection/default.nix            | 32 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiolifx-connection/default.nix

diff --git a/pkgs/development/python-modules/aiolifx-connection/default.nix b/pkgs/development/python-modules/aiolifx-connection/default.nix
deleted file mode 100644
index ae812d7d169e..000000000000
--- a/pkgs/development/python-modules/aiolifx-connection/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-  aiolifx,
-}:
-
-buildPythonPackage rec {
-  pname = "aiolifx-connection";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    pname = "aiolifx_connection";
-    inherit version;
-    hash = "sha256:09fydp5fqqh1s0vav39mw98i1la6qcgk17gch0m5ihyl9q50ks13";
-  };
-
-  propagatedBuildInputs = [ aiolifx ];
-
-  # tests are not implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "aiolifx_connection" ];
-
-  meta = {
-    description = "Wrapper for aiolifx to connect to a single LIFX device";
-    homepage = "https://github.com/bdraco/aiolifx_connection";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lukegb ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 14bb7b858c9b..231c7cabf889 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -86,6 +86,7 @@ mapAliases {
   aiohttp-session = throw "'aiohttp-session' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   aiohttp-wsgi = throw "'aiohttp-wsgi' was removed because 'homematicip' no longer depends on it"; # added 2026-12-24
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
+  aiolifx-connection = throw "'aiolifx-connection' was removed because Home Assistant now uses 'lifx-async'"; # added 2026-12-24
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c368b2569db..0e0ecfcf5c31 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -434,8 +434,6 @@ self: super: with self; {
 
   aiolifx = callPackage ../development/python-modules/aiolifx { };
 
-  aiolifx-connection = callPackage ../development/python-modules/aiolifx-connection { };
-
   aiolifx-effects = callPackage ../development/python-modules/aiolifx-effects { };
 
   aiolifx-themes = callPackage ../development/python-modules/aiolifx-themes { };
