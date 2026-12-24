From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.asyncssh: 2.24.1 -> 2.24.2
Date: Thu, 24 Dec 2026 09:41:05 +0000
Message-ID: <606832.patch.cd74af13b923@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/cd74af13b923f59226bc62f584c3b7d507e5013f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094105.df_S_2IGCAaOvuZBBgY54B5Mvhyf6g-_hcYdT1BRNso@z>

Diff: https://github.com/ronf/asyncssh/compare/v2.24.1...v2.24.2

Changelog: https://github.com/ronf/asyncssh/blob/v2.24.2/docs/changes.rst
(cherry picked from commit 3fcfe5090127afb16890d33acdc6a9f7690cb5d7)
---
 .../python-modules/asyncssh/default.nix       | 29 +++++--------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index b2f52026e404..d691bea83589 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -3,13 +3,11 @@
   bcrypt,
   buildPythonPackage,
   cryptography,
-  fetchPypi,
+  fetchFromGitHub,
   fido2,
   gssapi,
   ifaddr,
-  libnacl,
   libsodium,
-  nettle,
   openssh,
   openssl,
   pyopenssl,
@@ -22,19 +20,20 @@
 
 buildPythonPackage rec {
   pname = "asyncssh";
-  version = "2.24.1";
+  version = "2.24.2";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-78026bNfeYc1NbBkRKfJsKPGHZcIGyCMf90/2KQPHso=";
+  src = fetchFromGitHub {
+    owner = "ronf";
+    repo = "asyncssh";
+    tag = "v${version}";
+    hash = "sha256-wby8Jo9m5YyJIRlu4XJALMT1XlOSeXE6w14PqmQXS9o=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     cryptography
-    nettle
     typing-extensions
   ];
 
@@ -45,7 +44,6 @@ buildPythonPackage rec {
     fido2 = [ fido2 ];
     ifaddr = [ ifaddr ];
     gssapi = [ gssapi ];
-    libnacl = [ libnacl ];
     pkcs11 = [ python-pkcs11 ];
     pyOpenSSL = [ pyopenssl ];
   };
@@ -69,20 +67,7 @@ buildPythonPackage rec {
     ./fix-sftp-chmod-test-nixos.patch
   ];
 
-  disabledTestPaths = [
-    # Disables windows specific test (specifically the GSSAPI wrapper for Windows)
-    "tests/sspi_stub.py"
-  ];
-
   disabledTests = [
-    # No PIN set
-    "TestSKAuthCTAP2"
-    # Requires network access
-    "test_connect_timeout_exceeded"
-    # Fails in the sandbox
-    "test_forward_remote"
-    # Seems weirdly filesystem specific
-    "test_put_name_too_long"
     # SFTP copy ends up with an empty file on ZFS
     "test_copy_max_requests"
   ]
