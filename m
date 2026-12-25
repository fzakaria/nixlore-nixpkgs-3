From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.python-duco-client: drop
Date: Fri, 25 Dec 2026 01:11:38 +0000
Message-ID: <607097.patch.408cbaafec7b@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/408cbaafec7b37dac9b594fee0da40d3a7f19942
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-duco-client/default.nix            | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-duco-client/default.nix

diff --git a/pkgs/development/python-modules/python-duco-client/default.nix b/pkgs/development/python-modules/python-duco-client/default.nix
deleted file mode 100644
index 32dd82c536d0..000000000000
--- a/pkgs/development/python-modules/python-duco-client/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  aiohttp,
-  aioresponses,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytest-asyncio,
-  pytest-cov-stub,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "python-duco-client";
-  version = "0.6.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ronaldvdmeer";
-    repo = "python-duco-client";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-259aAdOltH/Yr+acIhFCe6M/JXCUQS80e8b15wlnVQM=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  nativeCheckInputs = [
-    aioresponses
-    pytest-asyncio
-    pytest-cov-stub
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "duco" ];
-
-  meta = {
-    description = "Async Python client for the Duco ventilation API";
-    homepage = "https://github.com/ronaldvdmeer/python-duco-client";
-    changelog = "https://github.com/ronaldvdmeer/python-duco-client/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5abba98deb5b..484287f02149 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -755,6 +755,7 @@ mapAliases {
   python-clementine-remote = throw "'python-clementine-remote' was removed because Home Assistant dropped the integration"; # Added 2026-06-04
   python-constraint = python-constraint2; # added 2026-10-20
   python-djvulibre = djvulibre-python; # Added 2026-08-07
+  python-duco-client = throw "'python-duco-client' was removed because Home Assistant now uses 'python-duco-connectivity'"; # added 2026-12-24
   python-etherscan-api = warnAlias "'python-etherscan-api' has been renamed to 'etherscan-python'" etherscan-python; # Added 2026-10-31
   python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
   python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c8e8390af27..40960a6beb47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17217,8 +17217,6 @@ self: super: with self; {
 
   python-dropbox-api = callPackage ../development/python-modules/python-dropbox-api { };
 
-  python-duco-client = callPackage ../development/python-modules/python-duco-client { };
-
   python-duco-connectivity = callPackage ../development/python-modules/python-duco-connectivity { };
 
   python-ecobee-api = callPackage ../development/python-modules/python-ecobee-api { };
