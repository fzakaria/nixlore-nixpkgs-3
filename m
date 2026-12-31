From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.google-auth: 2.57.0 -> 2.63.7
Date: Thu, 31 Dec 2026 11:25:44 +0000
Message-ID: <609787.patch.5c2c9a14ebae@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/5c2c9a14ebaeb09b9c28d94bbff08ddb3c6256a7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112544.HXX9z_tiPRqWsYIrQK0Llwyd5edfOpr7w4gMTWytX1Q@z>

---
 pkgs/development/python-modules/google-auth/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index c3300ac871c6..e52b5478935f 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "google-auth";
-  version = "2.57.0";
+  version = "2.63.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-auth-v${version}";
-    hash = "sha256-0g0uTpt03BrFLJ7vGptrUy3pVx8EAOKYV+uB2bJTJNQ=";
+    hash = "sha256-2FuxdeRh080A1/u8GOmiKHe529cV7ny6b/74jHKc0bE=";
   };
 
   sourceRoot = "${src.name}/packages/google-auth";
@@ -87,9 +87,6 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     "system_tests/"
-
-    # cryptography 44 compat issue
-    "tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"
   ];
 
   pythonImportsCheck = [
