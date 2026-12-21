From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.schema: migrate to pyproject
Date: Mon, 21 Dec 2026 09:24:18 +0000
Message-ID: <605397.patch.be74b60bfe71@nixpkgs.nixlore.dev>
In-Reply-To: <605397@nixpkgs.nixlore.dev>
References: <605397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605397/commits/be74b60bfe718c4296c5d989f78c835fa7d00000
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schema/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/schema/default.nix b/pkgs/development/python-modules/schema/default.nix
index 912ecffacdfd..b05ead9336f2 100644
--- a/pkgs/development/python-modules/schema/default.nix
+++ b/pkgs/development/python-modules/schema/default.nix
@@ -4,18 +4,23 @@
   fetchPypi,
   mock,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "schema";
   version = "0.7.8";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-6GzAjt1v5uJSJkj05H46MZIKdugszok3U1Qi4xCGKrU=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   pythonRemoveDeps = [ "contextlib2" ];
 
   nativeCheckInputs = [
