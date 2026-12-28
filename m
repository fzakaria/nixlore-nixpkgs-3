From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-remotedata: 0.4.2 -> 0.4.3
Date: Mon, 28 Dec 2026 22:59:14 +0000
Message-ID: <608705.patch.56466f71e667@nixpkgs.nixlore.dev>
In-Reply-To: <608705@nixpkgs.nixlore.dev>
References: <608705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608705/commits/56466f71e667ff090f8269988b326474c3fcb51a
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch build-system from setuptools-scm to hatchling + hatch-vcs,
  upstream now builds with hatchling; see release notes:
  https://github.com/astropy/pytest-remotedata/blob/v0.4.3/CHANGES.rst

- Add packaging as a runtime dependency (new in 0.4.3)

- Add passthru.updateScript (so the update bot can pick up future
  releases

- Take over maintainership

Assisted-by: Mistral Vibe <vibe@mistral.ai> (model: Mistral Large 4)
---
 .../pytest-remotedata/default.nix             | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-remotedata/default.nix b/pkgs/development/python-modules/pytest-remotedata/default.nix
index 4ef62ce4f7bf..f7f47d30f766 100644
--- a/pkgs/development/python-modules/pytest-remotedata/default.nix
+++ b/pkgs/development/python-modules/pytest-remotedata/default.nix
@@ -2,29 +2,37 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  hatch-vcs,
+  hatchling,
+  nix-update-script,
+  packaging,
   pytest,
   pytestCheckHook,
   setuptools,
-  setuptools-scm,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-remotedata";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pytest_remotedata";
     inherit (finalAttrs) version;
-    hash = "sha256-rT6qJpH+7MIHGJB2TTDgYhFUdXf5ZeLkQkQ1xdiHJ40=";
+    hash = "sha256-KXFPu+rWyeUD9WHeCGbFjcedFaXLFUgLsrlTYmMlAuQ=";
   };
 
   __darwinAllowLocalNetworking = true;
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   buildInputs = [ pytest ];
 
+  dependencies = [ packaging ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
@@ -34,11 +42,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pytest_remotedata" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Pytest plugin for controlling remote data access";
     homepage = "https://github.com/astropy/pytest-remotedata";
     changelog = "https://github.com/astropy/pytest-remotedata/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.smaret ];
   };
 })
