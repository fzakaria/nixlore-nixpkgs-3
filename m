From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.twinkly-client: drop
Date: Fri, 25 Dec 2026 01:12:04 +0000
Message-ID: <607097.patch.c8c1667e4a20@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/c8c1667e4a20c375faedeb4a3853bb0fb66ae1ee
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/twinkly-client/default.nix | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/twinkly-client/default.nix

diff --git a/pkgs/development/python-modules/twinkly-client/default.nix b/pkgs/development/python-modules/twinkly-client/default.nix
deleted file mode 100644
index a2c38ebf2106..000000000000
--- a/pkgs/development/python-modules/twinkly-client/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  aiohttp,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "twinkly-client";
-  version = "0.0.3";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-F/N6yMOvLHIfXvPyR7z3P/Rlh79OvCbvEiNwClLSLl8=";
-  };
-
-  propagatedBuildInputs = [ aiohttp ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "twinkly_client" ];
-
-  meta = {
-    description = "Python module to communicate with Twinkly LED strings";
-    homepage = "https://github.com/dr1rrb/py-twinkly-client";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b08616807a00..d3481c876789 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -961,6 +961,7 @@ mapAliases {
   tuyaha = throw "'tuyaha' has been removed because it is unmaintained upstream. Use 'tuya-iot-py-sdk' instead."; # Added 2026-11-22
   tvdb_api = throw "'tvdb_api' has been renamed to/replaced by 'tvdb-api'"; # Converted to throw 2025-10-29
   tweedledum = throw "'tweedledum' has been removed due to lack of upstream maintenance."; # Added 2025-11-22
+  twinkly-client = throw "'twinkly-client' was removed because Home Assistant now uses 'ttls'"; # added 2026-12-24
   twitter = throw "'twitter' has been removed because it was archived upstream"; # Added 2026-09-06
   type-infer = throw "'type-infer' has been removed because it was unmaintained upstream"; # Added 2026-11-02
   typed-ast = throw "typed-ast was removed because it went end of life in July 2023"; # added 2025-05-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5a7ca0bd5cc0..19bed5567fa8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21676,8 +21676,6 @@ self: super: with self; {
 
   twine = callPackage ../development/python-modules/twine { };
 
-  twinkly-client = callPackage ../development/python-modules/twinkly-client { };
-
   twisted = callPackage ../development/python-modules/twisted { };
 
   twitch-python = callPackage ../development/python-modules/twitch-python { };
