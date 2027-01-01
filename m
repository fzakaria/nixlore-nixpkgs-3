From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] offensive-azure: modernize
Date: Fri, 01 Jan 2027 23:11:28 +0000
Message-ID: <610349.patch.0da575052612@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/0da57505261285efe1007a78f0370232d3d33d64
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offensive-azure/package.nix | 29 ++++++++-------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/of/offensive-azure/package.nix b/pkgs/by-name/of/offensive-azure/package.nix
index cdc24cd6ffe2..2b08cf6d3610 100644
--- a/pkgs/by-name/of/offensive-azure/package.nix
+++ b/pkgs/by-name/of/offensive-azure/package.nix
@@ -13,15 +13,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "offensive-azure";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5JHix+/uGGhXM89VLimI81g4evci5ZUtNV1c1xopjuI=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
+  pythonRelaxDeps = [
+    "python-whois"
+    "pycryptodome"
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  pythonRemoveDeps = [ "uuid" ];
+
+  build-system = with python3.pkgs; [ poetry-core ];
+
+  dependencies = with python3.pkgs; [
     certifi
     charset-normalizer
     colorama
@@ -30,23 +35,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pycryptodome
     python-whois
     requests
-    requests
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    # Use default Python module
-    substituteInPlace pyproject.toml \
-      --replace 'uuid = "^1.30"' "" \
-      --replace 'python-whois = "^0.7.3"' 'python-whois = "*"'
-  '';
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
-  pythonImportsCheck = [
-    "offensive_azure"
-  ];
+  pythonImportsCheck = [ "offensive_azure" ];
 
   meta = {
     description = "Collection of offensive tools targeting Microsoft Azure";
