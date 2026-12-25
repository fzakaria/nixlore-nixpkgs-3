From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.sunwatcher: drop
Date: Fri, 25 Dec 2026 01:12:00 +0000
Message-ID: <607097.patch.7cef661bd7fc@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/7cef661bd7fc0dc8d508d8315c6c63cb85ddf310
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sunwatcher/default.nix     | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sunwatcher/default.nix

diff --git a/pkgs/development/python-modules/sunwatcher/default.nix b/pkgs/development/python-modules/sunwatcher/default.nix
deleted file mode 100644
index b0d11070116a..000000000000
--- a/pkgs/development/python-modules/sunwatcher/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "sunwatcher";
-  version = "0.2.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-u0vHCw0h0h6pgadBLPBSwv/4CXNj+3HIJCEtt2rdlWs=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "sunwatcher" ];
-
-  meta = {
-    description = "Python module for the SolarLog HTTP API";
-    homepage = "https://bitbucket.org/Lavode/sunwatcher/src/master/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index f42dde2ca6a9..f482a1bcda2a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -912,6 +912,7 @@ mapAliases {
   strawberry-django = strawberry-graphql-django; # Added 2026-07-14
   subunit2sql = throw "subunit2sql has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   subunit = python-subunit; # added 2026-06-21
+  sunwatcher = throw "'sunwatcher' was removed because Home Assistant now uses 'solarlog-cli'"; # added 2026-12-24
   supafunc = throw "'supafunc' has been replaced by 'supabase-functions'"; # Added 2026-03-08
   supervise_api = throw "'supervise_api' has been renamed to/replaced by 'supervise-api'"; # Converted to throw 2025-10-29
   swh-perfecthash = throw "'swh-perfecthash' has been renamed to/replaced by 'swh-shard'"; # added 2025-11-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b417f9dd0d9..584ac3aaaf9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20574,8 +20574,6 @@ self: super: with self; {
 
   suntime = callPackage ../development/python-modules/suntime { };
 
-  sunwatcher = callPackage ../development/python-modules/sunwatcher { };
-
   sunweg = callPackage ../development/python-modules/sunweg { };
 
   supabase = callPackage ../development/python-modules/supabase { };
