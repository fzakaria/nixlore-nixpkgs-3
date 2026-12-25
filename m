From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.solaredge-local: drop
Date: Fri, 25 Dec 2026 01:11:58 +0000
Message-ID: <607097.patch.65aac2903f60@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/65aac2903f60e2862bfa46d1601965e59151503f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../solaredge-local/default.nix               | 39 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/solaredge-local/default.nix

diff --git a/pkgs/development/python-modules/solaredge-local/default.nix b/pkgs/development/python-modules/solaredge-local/default.nix
deleted file mode 100644
index b778482ae5ad..000000000000
--- a/pkgs/development/python-modules/solaredge-local/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  uplink,
-  uplink-protobuf,
-}:
-
-buildPythonPackage rec {
-  pname = "solaredge-local";
-  version = "0.2.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "solaredge_local";
-    inherit version;
-    hash = "sha256-tGUr4zlMdyJqRyFAs7INiH5rJYPmu7qoaImg4dzW5rk=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    uplink
-    uplink-protobuf
-  ];
-
-  # Package has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "solaredge_local" ];
-
-  meta = {
-    description = "API wrapper to communicate locally with SolarEdge Inverters";
-    homepage = "https://github.com/drobtravels/solaredge-local";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b8dc7f6fd7e5..619669c25fb0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -880,6 +880,7 @@ mapAliases {
   smarthab = throw "'smarthab' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   smhi-pkg = throw "'smhi-pkg' was removed because Home Assistant now uses 'pysmhi'"; # added 2026-12-24
   smpp_pdu = throw "'smpp_pdu' has been renamed to/replaced by 'smpp-pdu'"; # Converted to throw 2025-10-29
+  solaredge-local = throw "'solaredge-local' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   sorl_thumbnail = throw "'sorl_thumbnail' has been renamed to/replaced by 'sorl-thumbnail'"; # Converted to throw 2025-10-29
   spacy_models = throw "'spacy_models' has been renamed to/replaced by 'spacy-models'"; # Converted to throw 2025-10-29
   spark_parser = throw "'spark_parser' has been renamed to/replaced by 'spark-parser'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0567ac103405..fe8d64936939 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19777,8 +19777,6 @@ self: super: with self; {
 
   softlayer = callPackage ../development/python-modules/softlayer { };
 
-  solaredge-local = callPackage ../development/python-modules/solaredge-local { };
-
   solaredge-web = callPackage ../development/python-modules/solaredge-web { };
 
   solaredged = callPackage ../development/python-modules/solaredged { };
