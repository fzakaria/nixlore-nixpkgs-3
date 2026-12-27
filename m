From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mwcli: cleanup, fix build
Date: Sun, 27 Dec 2026 09:11:15 +0000
Message-ID: <607968.patch.81ef2e57a06b@nixpkgs.nixlore.dev>
In-Reply-To: <607968@nixpkgs.nixlore.dev>
References: <607968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607968/commits/81ef2e57a06b934ef1c0802fc43da3735fe00e3c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mwcli/default.nix          | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mwcli/default.nix b/pkgs/development/python-modules/mwcli/default.nix
index d322a469dca1..e3e140e08a48 100644
--- a/pkgs/development/python-modules/mwcli/default.nix
+++ b/pkgs/development/python-modules/mwcli/default.nix
@@ -2,24 +2,34 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   docopt,
   para,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mwcli";
   version = "0.0.3";
-  format = "setuptools";
+  pyproject = true;
 
+  # No tags on GitHub
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-ADMb0P8WtXIcnGJ02R4l/TVfRewHc8ig45JurAWHGaA=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   # Prevent circular dependency
   pythonRemoveDeps = [ "mwxml" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     docopt
     para
   ];
@@ -33,4 +43,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
