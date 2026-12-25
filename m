From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.aiohttp-wsgi: drop
Date: Fri, 25 Dec 2026 01:10:34 +0000
Message-ID: <607097.patch.a56d2caebd93@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/a56d2caebd9314eba7e7914931524222fa05ef50
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-wsgi/default.nix   | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiohttp-wsgi/default.nix

diff --git a/pkgs/development/python-modules/aiohttp-wsgi/default.nix b/pkgs/development/python-modules/aiohttp-wsgi/default.nix
deleted file mode 100644
index 894fbd73175a..000000000000
--- a/pkgs/development/python-modules/aiohttp-wsgi/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "aiohttp-wsgi";
-  version = "0.10.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "etianen";
-    repo = "aiohttp-wsgi";
-    rev = "v${version}";
-    hash = "sha256-3Q00FidZWV1KueuHyHKQf1PsDJGOaRW6v/kBy7lzD4Q=";
-  };
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "aiohttp_wsgi" ];
-
-  meta = {
-    description = "WSGI adapter for aiohttp";
-    mainProgram = "aiohttp-wsgi-serve";
-    homepage = "https://github.com/etianen/aiohttp-wsgi";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e6a85cee31ec..14bb7b858c9b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -84,6 +84,7 @@ mapAliases {
   ailment = throw "'ailment' has been merged into 'angr'"; # Added 2026-08-20
   aiodukeenergy = throw "'aiodukeenergy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   aiohttp-session = throw "'aiohttp-session' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  aiohttp-wsgi = throw "'aiohttp-wsgi' was removed because 'homematicip' no longer depends on it"; # added 2026-12-24
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dad2f20757ec..1c368b2569db 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -394,8 +394,6 @@ self: super: with self; {
 
   aiohttp-utils = callPackage ../development/python-modules/aiohttp-utils { };
 
-  aiohttp-wsgi = callPackage ../development/python-modules/aiohttp-wsgi { };
-
   aiohue = callPackage ../development/python-modules/aiohue { };
 
   aiohwenergy = callPackage ../development/python-modules/aiohwenergy { };
