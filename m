From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.warrant: drop
Date: Fri, 25 Dec 2026 01:12:07 +0000
Message-ID: <607097.patch.6712c649aa93@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/6712c649aa935b36c746da274997cbf1d097fb47
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warrant/default.nix        | 63 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/development/python-modules/warrant/default.nix

diff --git a/pkgs/development/python-modules/warrant/default.nix b/pkgs/development/python-modules/warrant/default.nix
deleted file mode 100644
index 0d3b6a2385e0..000000000000
--- a/pkgs/development/python-modules/warrant/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  setuptools,
-  mock,
-  boto3,
-  envs,
-  python-jose,
-  requests,
-}:
-
-buildPythonPackage {
-  pname = "warrant";
-  version = "0.6.1";
-  pyproject = true;
-
-  # move to fetchPyPi when https://github.com/qwigo/warrant/issues/97 is fixed
-  src = fetchFromGitHub {
-    owner = "qwigo";
-    repo = "warrant";
-    rev = "ff2e4793d8479e770f2461ef7cbc0c15ee784395";
-    hash = "sha256-EZIzAEZqrp4ahegRH/fRr9FVOoAcaFnm6D9cYl5mgz8=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "fix-pip10-compat.patch";
-      url = "https://github.com/qwigo/warrant/commit/ae17d17d9888b9218a8facf6f6ad0bf4adae9a12.patch";
-      hash = "sha256-7IRvDoqQXUKlUHSmb/f28Y5m+2FULFXAb30O5bCIeNM=";
-    })
-  ];
-
-  build-system = [ setuptools ];
-
-  # this needs to go when 0.6.2 or later is released
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace-fail "python-jose-cryptodome>=1.3.2" "python-jose>=2.0.0"
-  '';
-
-  nativeCheckInputs = [ mock ];
-
-  dependencies = [
-    boto3
-    envs
-    python-jose
-    requests
-  ];
-
-  # all the checks are failing
-  doCheck = false;
-
-  pythonImportsCheck = [ "warrant" ];
-
-  meta = {
-    description = "Python library for using AWS Cognito with support for SRP";
-    homepage = "https://github.com/qwigo/warrant";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 76707c50fa52..662cfe2684f9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -996,6 +996,7 @@ mapAliases {
   vxi11 = throw "'vxi11' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-27
   Wand = throw "'Wand' has been renamed to/replaced by 'wand'"; # Converted to throw 2025-10-29
   waqiasync = throw "'waqiasync' was removed because Home Assistant now uses 'aiowaqi'"; # added 2026-12-24
+  warrant = throw "'warrant' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
   websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
   wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85c92f51cdae..fae2169c54b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22829,8 +22829,6 @@ self: super: with self; {
 
   warp-nn = callPackage ../development/python-modules/warp-nn { };
 
-  warrant = callPackage ../development/python-modules/warrant { };
-
   warrant-lite = callPackage ../development/python-modules/warrant-lite { };
 
   wasabi = callPackage ../development/python-modules/wasabi { };
