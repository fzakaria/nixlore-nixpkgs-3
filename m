From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.itemloaders: 1.3.2 -> 1.5.0
Date: Wed, 30 Dec 2026 08:09:17 +0000
Message-ID: <609331.patch.39291be777f8@nixpkgs.nixlore.dev>
In-Reply-To: <609331@nixpkgs.nixlore.dev>
References: <609331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609331/commits/39291be777f8775432a1dbb9a4935f91f5bf525c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230080917.JUS7xITBJjkyQq69Koub25OmK7HruY4ssKz9h8KgGfY@z>

Diff: https://github.com/scrapy/itemloaders/compare/v1.3.2...v1.5.0

Changelog: https://github.com/scrapy/itemloaders/raw/v1.5.0/docs/release-notes.rst
---
 .../python-modules/itemloaders/default.nix           | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/itemloaders/default.nix b/pkgs/development/python-modules/itemloaders/default.nix
index ed56a756b7fe..fb5be6b269e5 100644
--- a/pkgs/development/python-modules/itemloaders/default.nix
+++ b/pkgs/development/python-modules/itemloaders/default.nix
@@ -2,8 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
-  w3lib,
+  hatchling,
   parsel,
   jmespath,
   itemadapter,
@@ -12,20 +11,19 @@
 
 buildPythonPackage rec {
   pname = "itemloaders";
-  version = "1.3.2";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scrapy";
     repo = "itemloaders";
     tag = "v${version}";
-    hash = "sha256-Hs3FodJAWZGeo+kMmcto5WW433RekwVuucaJl8TKc+0=";
+    hash = "sha256-RUpz6TPHNknJ5UPSnxC+tUC00y8hFrvzeU7s2ojf2WM=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
-    w3lib
+  dependencies = [
     parsel
     jmespath
     itemadapter
