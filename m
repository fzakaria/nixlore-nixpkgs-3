From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.python-juicenet: drop
Date: Fri, 25 Dec 2026 01:11:40 +0000
Message-ID: <607097.patch.74ee63164ff0@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/74ee63164ff05393c81445fcf0d17e01acbad37d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-juicenet/default.nix               | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/python-juicenet/default.nix

diff --git a/pkgs/development/python-modules/python-juicenet/default.nix b/pkgs/development/python-modules/python-juicenet/default.nix
deleted file mode 100644
index cdd337169575..000000000000
--- a/pkgs/development/python-modules/python-juicenet/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage rec {
-  pname = "python-juicenet";
-  version = "1.1.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "jesserockz";
-    repo = "python-juicenet";
-    rev = "v${version}";
-    hash = "sha256-5RKnVwOfEHzFZCiC8OUpS8exKrENK+I3Ok45HlKEvtU=";
-  };
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyjuicenet" ];
-
-  meta = {
-    description = "Read and control Juicenet/Juicepoint/Juicebox based EVSE devices";
-    homepage = "https://github.com/jesserockz/python-juicenet";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 826b2d47383e..7793a3e24502 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -761,6 +761,7 @@ mapAliases {
   python-gammu = throw "'python-gammu' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
   python-jsonrpc-server = throw "python-jsonrpc-server has been removed because it was no longer used by anything"; # added 2025-11-11
+  python-juicenet = throw "'python-juicenet' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   python-Levenshtein = throw "'python-Levenshtein' has been renamed to/replaced by 'levenshtein'"; # Converted to throw 2025-10-29
   python-lz4 = throw "'python-lz4' has been renamed to/replaced by 'lz4'"; # Converted to throw 2025-10-29
   python-mbedtls = throw "'python-mbedtls' has been removed as it is unmaintained";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0df50781086..edee5e145aa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17323,8 +17323,6 @@ self: super: with self; {
 
   python-jsonpath = callPackage ../development/python-modules/python-jsonpath { };
 
-  python-juicenet = callPackage ../development/python-modules/python-juicenet { };
-
   python-kadmin-rs = callPackage ../development/python-modules/python-kadmin-rs { };
 
   python-kasa = callPackage ../development/python-modules/python-kasa { };
