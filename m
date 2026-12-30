From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coolname: 2.2.0 -> 5.0.0
Date: Wed, 30 Dec 2026 18:00:25 +0000
Message-ID: <609512.patch.ac1d612046d5@nixpkgs.nixlore.dev>
In-Reply-To: <609512@nixpkgs.nixlore.dev>
References: <609512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609512/commits/ac1d612046d5269d8d2fabbff9eb408b5074a7a1
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/alexanderlukanin13/coolname/compare/2.2.0...5.0.0
---
 pkgs/development/python-modules/coolname/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coolname/default.nix b/pkgs/development/python-modules/coolname/default.nix
index d83bc41ff415..ed154802100f 100644
--- a/pkgs/development/python-modules/coolname/default.nix
+++ b/pkgs/development/python-modules/coolname/default.nix
@@ -3,22 +3,30 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "coolname";
-  version = "2.2.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alexanderlukanin13";
     repo = "coolname";
     tag = version;
-    hash = "sha256-6po9SJGVvOEoSSBtRsbbFE59APFrSkF7uQqaJA8ejoU=";
+    hash = "sha256-ptBD5Md0IYJlcM8vwb4JcmilSStTUuXDXBDRemoMaOk=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==80.10.1" "setuptools" \
+      --replace-fail "setuptools-scm==9.2.2" "setuptools-scm"
+  '';
+
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   pythonImportsCheck = [
