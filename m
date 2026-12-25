From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.reparser: drop
Date: Fri, 25 Dec 2026 01:11:48 +0000
Message-ID: <607097.patch.0e198b4f27e2@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/0e198b4f27e2af5e72017aa0cfc16a685435e848
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reparser/default.nix       | 30 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/reparser/default.nix

diff --git a/pkgs/development/python-modules/reparser/default.nix b/pkgs/development/python-modules/reparser/default.nix
deleted file mode 100644
index 71b7df10d62a..000000000000
--- a/pkgs/development/python-modules/reparser/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage rec {
-  pname = "reparser";
-  version = "1.4.3";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "xmikos";
-    repo = "reparser";
-    rev = "v${version}";
-    hash = "sha256-AX/qfyI6is5ie2qSEWpVRAM5xrQBlDMkFhJ4y0WBZxM=";
-  };
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "reparser" ];
-
-  meta = {
-    description = "Simple regex-based lexer/parser for inline markup";
-    homepage = "https://github.com/xmikos/reparser";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ee0b6f98d433..407a4c14234f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -821,6 +821,7 @@ mapAliases {
   readme_renderer = throw "'readme_renderer' has been renamed to/replaced by 'readme-renderer'"; # Converted to throw 2025-10-29
   readthedocs-sphinx-ext = throw "'readthedocs-sphinx-ext' has been removed because it was archived upstream."; # added 2025-12-03
   recursivePthLoader = throw "'recursivePthLoader' has been renamed to/replaced by 'recursive-pth-loader'"; # Converted to throw 2025-10-29
+  reparser = throw "'reparser' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   repeated_test = throw "'repeated_test' has been renamed to/replaced by 'repeated-test'"; # Converted to throw 2025-10-29
   repoze_lru = throw "'repoze_lru' has been renamed to/replaced by 'repoze-lru'"; # Converted to throw 2025-10-29
   repoze_sphinx_autointerface = throw "'repoze_sphinx_autointerface' has been renamed to/replaced by 'repoze-sphinx-autointerface'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96515c81bc13..fc9052277594 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18375,8 +18375,6 @@ self: super: with self; {
 
   reorder-python-imports = callPackage ../development/python-modules/reorder-python-imports { };
 
-  reparser = callPackage ../development/python-modules/reparser { };
-
   repath = callPackage ../development/python-modules/repath { };
 
   repeated-test = callPackage ../development/python-modules/repeated-test { };
