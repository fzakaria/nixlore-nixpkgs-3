From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.circuit-webhook: drop
Date: Fri, 25 Dec 2026 01:10:52 +0000
Message-ID: <607097.patch.081973172bc5@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/081973172bc590baabc7e4c8c65cdb170075c500
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../circuit-webhook/default.nix               | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/circuit-webhook/default.nix

diff --git a/pkgs/development/python-modules/circuit-webhook/default.nix b/pkgs/development/python-modules/circuit-webhook/default.nix
deleted file mode 100644
index 29b6fe132843..000000000000
--- a/pkgs/development/python-modules/circuit-webhook/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "circuit-webhook";
-  version = "1.0.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-NhePKBfzdkw7iVHmVrOxf8ZcQrb1Sq2xMIfu4P9+Ppw=";
-  };
-
-  build-system = [ setuptools ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "circuit_webhook" ];
-
-  meta = {
-    description = "Module for Unify Circuit API webhooks";
-    homepage = "https://github.com/braam/unify/tree/master/circuit-webhook-python";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 14fb997ef218..efc5dd362e9d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -195,6 +195,7 @@ mapAliases {
   chart-studio = throw "'chart-studio' has been removed as it is no longer maintained upstream"; # Added 2026-03-12
   cheetah3 = ct3; # added 2026-07-24
   chromeprint = throw "'chromaprint' was removed as it depended on m2r which was removed."; # Added 2026-05-27
+  circuit-webhook = throw "'circuit-webhook' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
   claripy = throw "'claripy' has been merged into 'angr'"; # Added 2026-09-27
   class-doc = throw "'class-doc' has been removed as its no longer used and no longer updated '"; # Added 2026-11-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7b826c70320..0916da3142d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3172,8 +3172,6 @@ self: super: with self; {
 
   cinemagoer = callPackage ../development/python-modules/cinemagoer { };
 
-  circuit-webhook = callPackage ../development/python-modules/circuit-webhook { };
-
   circuitbreaker = callPackage ../development/python-modules/circuitbreaker { };
 
   circus = callPackage ../development/python-modules/circus { };
