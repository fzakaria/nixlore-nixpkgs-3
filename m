From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.sgmllib3k: drop
Date: Mon, 21 Dec 2026 19:37:17 +0000
Message-ID: <605668.patch.355a72d32e4f@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668/commits/355a72d32e4ffbf0add551546f095056f3bf50df
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream explicitly disclaims maintenance. Feedparser switched to
feedparser-sgmllib in 6.0.13 and SABnzbd was the last consumer.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../python-modules/sgmllib3k/default.nix      | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sgmllib3k/default.nix

diff --git a/pkgs/development/python-modules/sgmllib3k/default.nix b/pkgs/development/python-modules/sgmllib3k/default.nix
deleted file mode 100644
index 31baefc1c7f1..000000000000
--- a/pkgs/development/python-modules/sgmllib3k/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "sgmllib3k";
-  version = "1.0.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-eGj7HIv6dkwaxWPTzzacOB0TJdNhJJM6cm8p/NqoEuk=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  disabledTests = [ "test_declaration_junk_chars" ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "sgmllib" ];
-
-  meta = {
-    homepage = "https://pypi.org/project/sgmllib3k/";
-    description = "Python 3 port of sgmllib";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ lovesegfault ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cb427f73266d..d873f35d2fcb 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -772,6 +772,7 @@ mapAliases {
   setuptools_scm = throw "'setuptools_scm' has been renamed to/replaced by 'setuptools-scm'"; # Converted to throw 2025-10-29
   setuptoolsRustBuildHook = lib.warn "setuptoolsRustBuildHook is deprecated. Instead, include 'setuptools-rust' via 'build-system'" setuptools-rust; # added 2025-12-07
   setuptoolsTrial = throw "'setuptoolsTrial' has been renamed to/replaced by 'setuptools-trial'"; # Converted to throw 2025-10-29
+  sgmllib3k = throw "'sgmllib3k' was removed because it is unmaintained upstream and has no remaining consumers in nixpkgs"; # added 2026-12-21
   sharkiqpy = throw "'sharkiqpy' has been renamed to/replaced by 'sharkiq'"; # Converted to throw 2025-10-29
   shippai = throw "shippai has been removed because the upstream repository was archived in 2023"; # added 2025-07-09
   showit = throw "'showit' has been removed because the upstream is unmaintained"; # Added 2026-08-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51708015f2b7..2948c6e47bb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19434,8 +19434,6 @@ self: super: with self; {
 
   sfrbox-api = callPackage ../development/python-modules/sfrbox-api { };
 
-  sgmllib3k = callPackage ../development/python-modules/sgmllib3k { };
-
   sgp4 = callPackage ../development/python-modules/sgp4 { };
 
   sh = callPackage ../development/python-modules/sh { };
