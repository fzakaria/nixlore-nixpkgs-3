From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gam: 7.43.04 -> 7.57.03
Date: Wed, 23 Dec 2026 20:52:40 +0000
Message-ID: <606632.patch.823b04a5bfcc@nixpkgs.nixlore.dev>
In-Reply-To: <606632@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632/commits/823b04a5bfccc0bf42d648f20ee8292f489c7b94
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GAM-team/GAM/releases/tag/v7.57.03
Assisted-by: Claude Code (Claude Opus 5.6)
Co-authored-by: Al Johri <al.johri@gmail.com>
---
 pkgs/by-name/ga/gam/modern-httplib2.nix | 65 +++++++++++++++++++++++++
 pkgs/by-name/ga/gam/package.nix         | 25 ++++++++--
 2 files changed, 85 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ga/gam/modern-httplib2.nix

diff --git a/pkgs/by-name/ga/gam/modern-httplib2.nix b/pkgs/by-name/ga/gam/modern-httplib2.nix
new file mode 100644
index 000000000000..2831acc2cdea
--- /dev/null
+++ b/pkgs/by-name/ga/gam/modern-httplib2.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  certifi,
+  cryptography,
+  fetchFromGitHub,
+  google-api-python-client,
+  google-auth,
+  google-auth-httplib2,
+  h2,
+  httpcore,
+  pyparsing,
+  pysocks,
+  pytest-timeout,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "modern-httplib2";
+  version = "1.32.1-3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "GAM-team";
+    repo = "modern-httplib2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zOe7QEQDogoz7Esu2lW+SLyFb4g+VhDyHdZZwznYNe0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    certifi
+    h2
+    httpcore
+    pyparsing
+  ];
+
+  optional-dependencies.socks = [ pysocks ];
+
+  nativeCheckInputs = [
+    cryptography
+    google-api-python-client
+    google-auth
+    google-auth-httplib2
+    pytest-timeout
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.socks;
+
+  __darwinAllowLocalNetworking = true;
+
+  pythonImportsCheck = [ "modern_httplib2" ];
+
+  meta = {
+    description = "Drop-in replacement for httplib2 powered by httpcore and h2";
+    homepage = "https://github.com/GAM-team/modern-httplib2";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ thanegill ];
+  };
+})
diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index f41d7c0b4c70..258797fbb5d5 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -5,36 +5,40 @@
   python3,
   yubikey-manager,
   nix-update-script,
+  _experimental-update-script-combinators,
   cacert,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gam";
-  version = "7.43.04";
+  version = "7.57.03";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GAM-team";
     repo = "GAM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-toAYDYkgBuhHaUbMnhSWPRDkhB5C/a0xQVMPTZj9xXM=";
+    hash = "sha256-4gpk1ehrfdzxyMP5PGEkwdX46ZqXSdA7Dnt6DOHANG4=";
   };
 
   build-system = [ python3.pkgs.hatchling ];
 
+  # Upstream pins every dependency with ==.
+  pythonRelaxDeps = true;
+
   dependencies =
     with python3.pkgs;
     [
       arrow
-      chardet_5
+      chardet
       cryptography
       filelock
       google-api-python-client
       google-auth
       google-auth-httplib2
       google-auth-oauthlib
-      httplib2
       lxml
+      finalAttrs.passthru.modern-httplib2
       passlib
       pathvalidate
       pysocks
@@ -70,7 +74,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "gam" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    # Replacement for httplib2 that only gam uses.
+    modern-httplib2 = python3.pkgs.callPackage ./modern-httplib2.nix { };
+
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        # Only match releases, not alphas, which are tagged with a date.
+        extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
+      })
+      (nix-update-script { attrPath = "gam.modern-httplib2"; })
+    ];
+  };
 
   meta = {
     description = "Command line management for Google Workspace";
