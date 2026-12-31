From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3Packages.ds-reporting-lib: remove
Date: Thu, 31 Dec 2026 09:48:50 +0000
Message-ID: <609763.patch.969f2e1b8a7c@nixpkgs.nixlore.dev>
In-Reply-To: <609763@nixpkgs.nixlore.dev>
References: <609763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609763/commits/969f2e1b8a7ca3309ee81b62cdf8f83ac2399795
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped in
https://github.com/owasp-dep-scan/dep-scan/commit/d5c9800ca495ac7718892dcc7b1b7d6199587f3e

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../ds-reporting-lib/default.nix              | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ds-reporting-lib/default.nix

diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
deleted file mode 100644
index 61c75c41bc80..000000000000
--- a/pkgs/development/python-modules/ds-reporting-lib/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  dep-scan,
-
-  # build
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "ds-reporting-lib";
-  inherit (dep-scan) version src;
-  pyproject = true;
-
-  sourceRoot = "${src.name}/packages/reporting-lib";
-
-  build-system = [
-    setuptools
-  ];
-
-  pythonImportsCheck = [ "reporting_lib" ];
-
-  # no tests
-  doCheck = false;
-
-  meta = {
-    description = "Reporting library for owasp depscan";
-    inherit (dep-scan.meta)
-      homepage
-      license
-      maintainers
-      teams
-      ;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9b7bb66772fc..1ed26ca63207 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -253,6 +253,7 @@ mapAliases {
   docker_pycreds = throw "'docker_pycreds' has been renamed to/replaced by 'docker-pycreds'"; # Converted to throw 2025-10-29
   dogpile_cache = throw "'dogpile_cache' has been renamed to/replaced by 'dogpile-cache'"; # Converted to throw 2025-10-29
   dragonfly = dragonfly2; # Added 2026-11-07
+  ds-reporting-lib = throw "'ds-reporting-lib' has been removed as it was dropped upstream in dep-scan 7.0.0."; # Added 2026-12-30
   duckduckgo-search = throw "duckduckgo-search was renamed to ddgs, use ddgs instead"; # added 2025-10-20
   duct-py = duct; # added 2026-10-13
   dukpy = throw "'dukpy' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdc115489fe4..a1c1a8ef3689 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5394,8 +5394,6 @@ self: super: with self; {
 
   ds-analysis-lib = callPackage ../development/python-modules/ds-analysis-lib { };
 
-  ds-reporting-lib = callPackage ../development/python-modules/ds-reporting-lib { };
-
   ds-server-lib = callPackage ../development/python-modules/ds-server-lib { };
 
   ds-store = callPackage ../development/python-modules/ds-store { };
