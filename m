From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.asyncssh: 1.15.1 -> 1.16.1, fixing build with some caveats around ec25519 support
Date: Wed, 01 May 2019 00:27:45 +0000
Message-ID: <60553.patch.bb00d468116d@nixpkgs.nixlore.dev>
In-Reply-To: <60553@nixpkgs.nixlore.dev>
References: <60553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60553/commits/bb00d468116d13b80be63fb3353c996c8c67aa03
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asyncssh requires openssl 1.1.x for ec25519 support, but the default
cryptography and pyopenssl packages are built against openssl 1.0.x.
however, forcing overrides of these using openssl 1.1.x will produce
package collisions meaning asyncssh may not be installable in the same
environment as most other default python packages. so rather than do
that by default, supply an easy route for those who want ec25519
support
---
 .../python-modules/asyncssh/default.nix       | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index bea0857f0cf5..330f2583b433 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -3,31 +3,42 @@
 , bcrypt, gssapi, libnacl, libsodium, nettle, pyopenssl
 , openssl }:
 
-buildPythonPackage rec {
+let
+  # asyncssh requires openssl 1.1.x for ec25519 support, but the default cryptography and
+  # pyopenssl packages are built against openssl 1.0.x. to enable ec25519 support, supply
+  # this package with a 1.1.x openssl package. note however that this may produce package
+  # collisions with (and not be installable in the same environment as) any of the python
+  # packages that depend on the default cryptography or pyopenssl.
+  cryptography' = (cryptography.override { inherit openssl; });
+  pyopenssl' = (pyopenssl.override { inherit openssl; cryptography = cryptography'; });
+in buildPythonPackage rec {
   pname = "asyncssh";
-  version = "1.15.1";
+  version = "1.16.1";
   disabled = pythonOlder "3.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f2065a8b3af0c514c8de264e7b01f08df5213b707bacb7e7c080bd46c3e3bc35";
+    sha256 = "0qia1ay2dhwps5sfh0hif7mrv7yxvykxs9l7cmfp4m6hmqnn3r5r";
   };
 
   propagatedBuildInputs = [
     bcrypt
-    cryptography
+    cryptography'
     gssapi
     libnacl
     libsodium
     nettle
-    pyopenssl
+    pyopenssl'
   ];
 
   checkInputs = [ openssl ];
 
-  # Disables windows specific test (specifically the GSSAPI wrapper for Windows)
+  # Disables windows specific test (specifically the GSSAPI wrapper for Windows) and
+  # prevents sftp test from attempting to set permission bits which we're not allowed
+  # to in the sandbox environment.
   postPatch = ''
     rm ./tests/sspi_stub.py
+    substituteInPlace ./tests/test_sftp.py --replace "0o4321" "0o321"
   '';
 
   meta = with stdenv.lib; {
