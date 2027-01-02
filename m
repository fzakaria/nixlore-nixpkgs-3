From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.attrs: 26.1.0 -> 26.2.0
Date: Sat, 02 Jan 2027 01:38:21 +0000
Message-ID: <610392.patch.caf7fe91c039@nixpkgs.nixlore.dev>
In-Reply-To: <610392@nixpkgs.nixlore.dev>
References: <610392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610392/commits/caf7fe91c039a376d4eab4bdeda05c0f73992a50
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-attrs/attrs/releases/tag/26.2.0
---
 pkgs/development/python-modules/attrs/default.nix           | 6 +++---
 .../python-modules/attrs/remove-hatch-plugins.patch         | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/attrs/default.nix b/pkgs/development/python-modules/attrs/default.nix
index 275ec8412c7a..d14744c7bc9e 100644
--- a/pkgs/development/python-modules/attrs/default.nix
+++ b/pkgs/development/python-modules/attrs/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "attrs";
-  version = "26.1.0";
+  version = "26.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-0DzricsyKo/XBtT7kZQHN7ZkKqNpmP4TCpvJbJhe/zI=";
+    hash = "sha256-bhmHbs4di9UCDQtmR4tBQuHiS6M6mOVhJPP+wQS1/LI=";
   };
 
   patches = [
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
   outputs = [
     "out"
diff --git a/pkgs/development/python-modules/attrs/remove-hatch-plugins.patch b/pkgs/development/python-modules/attrs/remove-hatch-plugins.patch
index f8c92ba878d4..e2a742df0b90 100644
--- a/pkgs/development/python-modules/attrs/remove-hatch-plugins.patch
+++ b/pkgs/development/python-modules/attrs/remove-hatch-plugins.patch
@@ -6,8 +6,8 @@ index 0b59809..8811148 100644
  # SPDX-License-Identifier: MIT
  
  [build-system]
--requires = ["hatchling", "hatch-vcs", "hatch-fancy-pypi-readme>=23.2.0"]
-+requires = ["hatchling"]
+-requires = ["hatchling>=1.27.0", "hatch-vcs", "hatch-fancy-pypi-readme>=23.2.0"]
++requires = ["hatchling>=1.27.0"]
  build-backend = "hatchling.build"
  
  
