From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] gcp-scanner: add pyprojectVersionPatchHook
Date: Fri, 01 Jan 2027 23:11:19 +0000
Message-ID: <610349.patch.97828da41f67@nixpkgs.nixlore.dev>
In-Reply-To: <610349@nixpkgs.nixlore.dev>
References: <610349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610349/commits/97828da41f67c6b1289762f5398fdc9a90eed46a
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcp-scanner/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gc/gcp-scanner/package.nix b/pkgs/by-name/gc/gcp-scanner/package.nix
index 2d5971151159..c87bdfe79e6d 100644
--- a/pkgs/by-name/gc/gcp-scanner/package.nix
+++ b/pkgs/by-name/gc/gcp-scanner/package.nix
@@ -18,12 +18,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3.pkgs; [
     setuptools
     setuptools-git-versioning
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  nativeBuildInputs = with python3.pkgs; [ pyprojectVersionPatchHook ];
+
+  dependencies = with python3.pkgs; [
     google-api-python-client
     google-cloud-container
     google-cloud-iam
@@ -32,9 +34,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     requests
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
   pythonImportsCheck = [
     "gcp_scanner"
