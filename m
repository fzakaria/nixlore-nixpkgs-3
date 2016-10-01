From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "flake8: 2.5.4 -> 3.0.4"
Date: Sat, 01 Oct 2016 15:03:32 +0000
Message-ID: <19132.patch.14510fdc73f7@nixpkgs.nixlore.dev>
In-Reply-To: <19132@nixpkgs.nixlore.dev>
References: <19132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19132/commits/14510fdc73f7a54a4da9d45c48ab36cc6c1128fe
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7026cdf9e9d0d221534238023b7efbf1f04547a5.
This reverts commit 0675eb1b5d82e986589e3fc6ed5ebf1b798c0e7e.
This reverts commit 3c88d3a9c4224801ba4ae34abac0a8d342640795.

---

flake8 versions 2 and 3 are api incompatible and this update breaks
stuff. Version 3 should be added as a seperate expression and compatible
packages should use it explicitly.
---
 .../move-pytest-config-to-pytest-ini.patch    | 22 -------------------
 pkgs/top-level/python-packages.nix            | 17 ++++----------
 2 files changed, 4 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flake8/move-pytest-config-to-pytest-ini.patch

diff --git a/pkgs/development/python-modules/flake8/move-pytest-config-to-pytest-ini.patch b/pkgs/development/python-modules/flake8/move-pytest-config-to-pytest-ini.patch
deleted file mode 100644
index d75d8e7bd0ad..000000000000
--- a/pkgs/development/python-modules/flake8/move-pytest-config-to-pytest-ini.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff -r ad8325924f04 pytest.ini
---- /dev/null	Thu Jan 01 00:00:00 1970 +0000
-+++ b/pytest.ini	Fri Sep 30 12:28:39 2016 +0200
-@@ -0,0 +1,4 @@
-+[pytest]
-+-norecursedirs = .git .* *.egg* old docs dist build
-+-addopts = -rwv
-+
-diff -r ad8325924f04 setup.cfg
---- a/setup.cfg	Fri Sep 30 09:22:39 2016 +0200
-+++ b/setup.cfg	Fri Sep 30 12:28:39 2016 +0200
-@@ -12,10 +12,6 @@
- 	pycodestyle >= 2.0.0, < 2.1.0
- 	mccabe >= 0.5.0, < 0.6.0
- 
--[pytest]
--norecursedirs = .git .* *.egg* old docs dist build
--addopts = -rw
--
- [egg_info]
- tag_build = 
- tag_date = 0
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3950406f645..641127ca40bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10539,24 +10539,15 @@ in modules // {
 
   flake8 = buildPythonPackage rec {
     name = "flake8-${version}";
-    version = "3.0.4";
+    version = "2.5.4";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/f/flake8/${name}.tar.gz";
-      sha256 = "03cpdrjxh0fyi2qpdxbbrmxw7whiq3xr3p958gr6yzghk34i1hml";
+      sha256 = "0bs9cz4fr99r2rwig1b8jwaadl1nan7kgpdzqwj0bwbckwbmh7nc";
     };
 
-    buildInputs = with self; [ nose mock pytestrunner pytest ];
-    propagatedBuildInputs = with self; [ pyflakes pep8 mccabe enum34 configparser pycodestyle ];
-
-    patches = [
-      ../development/python-modules/flake8/move-pytest-config-to-pytest-ini.patch
-    ];
-
-    # Tests fail due to missing ini file.
-    preCheck = ''
-      touch tox.ini
-    '';
+    buildInputs = with self; [ nose mock ];
+    propagatedBuildInputs = with self; [ pyflakes pep8 mccabe ];
 
     meta = {
       description = "Code checking using pep8 and pyflakes";
