From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.aiohttp-session: drop
Date: Fri, 25 Dec 2026 01:10:33 +0000
Message-ID: <607097.patch.797cab6d872b@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/797cab6d872bae4eb25383efbd3584f01bf26caf
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiohttp-session/default.nix               | 54 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aiohttp-session/default.nix

diff --git a/pkgs/development/python-modules/aiohttp-session/default.nix b/pkgs/development/python-modules/aiohttp-session/default.nix
deleted file mode 100644
index b7ffd5565eed..000000000000
--- a/pkgs/development/python-modules/aiohttp-session/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  aiohttp,
-
-  # optional-dependencies
-  aiomcache,
-  cryptography,
-  pynacl,
-  redis,
-}:
-
-buildPythonPackage rec {
-  pname = "aiohttp-session";
-  version = "2.12.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "aio-libs";
-    repo = "aiohttp-session";
-    tag = "v${version}";
-    hash = "sha256-mGWtHo/+jdCmv3TmUUv42hWSiLzPiP5ytB25pVyvZig=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ aiohttp ];
-
-  optional-dependencies = {
-    aioredis = [ redis ];
-    aiomcache = [ aiomcache ];
-    pycrypto = [ cryptography ];
-    secure = [ cryptography ];
-    pynacl = [ pynacl ];
-  };
-
-  doCheck = false; # runs redis in docker
-
-  pythonImportsCheck = [ "aiohttp_session" ];
-
-  meta = {
-    description = "Web sessions for aiohttp.web";
-    homepage = "https://github.com/aio-libs/aiohttp-session";
-    changelog = "https://github.com/aio-libs/aiohttp-session/blob/${src.rev}/CHANGES.txt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b244bf680c94..e6a85cee31ec 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -83,6 +83,7 @@ mapAliases {
   affine-gaps = throw "'affine-gaps' has been renamed to 'affinegaps'"; # Added 2026-11-16
   ailment = throw "'ailment' has been merged into 'angr'"; # Added 2026-08-20
   aiodukeenergy = throw "'aiodukeenergy' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  aiohttp-session = throw "'aiohttp-session' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiopowerwall = throw "'aiopowerwall' was removed because Home Assistant no longer uses it"; # added 2026-12-07
   aioquic_1_2 = throw "'aioquic_1_2' has been removed because mitmproxy upgraded to a newer version."; # Added 2026-12-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 673ad5c38ed5..dad2f20757ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -382,8 +382,6 @@ self: super: with self; {
 
   aiohttp-retry = callPackage ../development/python-modules/aiohttp-retry { };
 
-  aiohttp-session = callPackage ../development/python-modules/aiohttp-session { };
-
   aiohttp-socks = callPackage ../development/python-modules/aiohttp-socks { };
 
   aiohttp-sse = callPackage ../development/python-modules/aiohttp-sse { };
