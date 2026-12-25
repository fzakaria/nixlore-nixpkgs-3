From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.pytankerkoenig: drop
Date: Fri, 25 Dec 2026 01:11:37 +0000
Message-ID: <607097.patch.21cb0e2216b5@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/21cb0e2216b5e751086d21271613123bdb1bda5b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytankerkoenig/default.nix | 27 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pytankerkoenig/default.nix

diff --git a/pkgs/development/python-modules/pytankerkoenig/default.nix b/pkgs/development/python-modules/pytankerkoenig/default.nix
deleted file mode 100644
index 74446f524768..000000000000
--- a/pkgs/development/python-modules/pytankerkoenig/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "pytankerkoenig";
-  version = "0.0.7";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-IBydKTLqF8ihwSL5EJVtYGYJol6uf4O+O6IMS1R4Lgg=";
-  };
-
-  # Tests require an API key and network access
-  doCheck = false;
-  pythonImportsCheck = [ "pytankerkoenig" ];
-
-  meta = {
-    description = "Python module to get fuel data from tankerkoenig.de";
-    homepage = "https://github.com/ultrara1n/pytankerkoenig";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2e3d5b55e2be..5abba98deb5b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -738,6 +738,7 @@ mapAliases {
   PyStemmer = throw "'PyStemmer' has been renamed to/replaced by 'pystemmer'"; # Converted to throw 2025-10-29
   pysuez = throw "'pysuez' has been renamed to/replaced by 'pysuezv2'"; # Converted to throw 2025-10-29
   pytado = throw "'pytado' has been renamed to/replaced by 'python-tado'"; # Converted to throw 2025-10-29
+  pytankerkoenig = throw "'pytankerkoenig' was removed because Home Assistant now uses 'aiotankerkoenig'"; # added 2026-12-24
   pytedee-async = aiotedee; # added 2025-07-06
   pytest-cram = throw "'pytest-cram' was removed because it was unmaintained"; # added 2026-07-14
   pytest-kafka = throw "'pytest-kafka' was removed because it is no longer used"; # added 2026-06-17
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a4ee4f35fd5..2c8e8390af27 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16749,8 +16749,6 @@ self: super: with self; {
 
   pytango = callPackage ../development/python-modules/pytango { };
 
-  pytankerkoenig = callPackage ../development/python-modules/pytankerkoenig { };
-
   pytap2 = callPackage ../development/python-modules/pytap2 { };
 
   pytapo = callPackage ../development/python-modules/pytapo { };
