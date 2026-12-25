From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.somfy-mylink-synergy: drop
Date: Fri, 25 Dec 2026 01:11:59 +0000
Message-ID: <607097.patch.f7c8cc0d4f90@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/f7c8cc0d4f90f65539fa29e5c7da911b48a94f2c
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../somfy-mylink-synergy/default.nix          | 30 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/somfy-mylink-synergy/default.nix

diff --git a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix b/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
deleted file mode 100644
index 665623f45df2..000000000000
--- a/pkgs/development/python-modules/somfy-mylink-synergy/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage rec {
-  pname = "somfy-mylink-synergy";
-  version = "1.0.6";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "bendews";
-    repo = "somfy-mylink-synergy";
-    rev = "v${version}";
-    hash = "sha256-+dWHtfDqi48Obknjdu5XbrY0/DRc6vOJcr91WhY6Qak=";
-  };
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "somfy_mylink_synergy" ];
-
-  meta = {
-    description = "Python API to utilise the Somfy Synergy JsonRPC API";
-    homepage = "https://github.com/bendews/somfy-mylink-synergy";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 619669c25fb0..f42dde2ca6a9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -881,6 +881,7 @@ mapAliases {
   smhi-pkg = throw "'smhi-pkg' was removed because Home Assistant now uses 'pysmhi'"; # added 2026-12-24
   smpp_pdu = throw "'smpp_pdu' has been renamed to/replaced by 'smpp-pdu'"; # Converted to throw 2025-10-29
   solaredge-local = throw "'solaredge-local' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  somfy-mylink-synergy = throw "'somfy-mylink-synergy' was removed because Home Assistant now uses 'pysomfymylink'"; # added 2026-12-24
   sorl_thumbnail = throw "'sorl_thumbnail' has been renamed to/replaced by 'sorl-thumbnail'"; # Converted to throw 2025-10-29
   spacy_models = throw "'spacy_models' has been renamed to/replaced by 'spacy-models'"; # Converted to throw 2025-10-29
   spark_parser = throw "'spark_parser' has been renamed to/replaced by 'spark-parser'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe8d64936939..8b417f9dd0d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19799,8 +19799,6 @@ self: super: with self; {
 
   somajo = callPackage ../development/python-modules/somajo { };
 
-  somfy-mylink-synergy = callPackage ../development/python-modules/somfy-mylink-synergy { };
-
   somweb = callPackage ../development/python-modules/somweb { };
 
   sonos-websocket = callPackage ../development/python-modules/sonos-websocket { };
