From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] pycrypto: fix build on darwin
Date: Wed, 14 May 2014 01:32:55 +0000
Message-ID: <2638.patch.b4be4e5270b0@nixpkgs.nixlore.dev>
In-Reply-To: <2638@nixpkgs.nixlore.dev>
References: <2638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2638/commits/b4be4e5270b04c68be612d6c2f22a2f72107ca50
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycrypto/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycrypto/default.nix b/pkgs/development/python-modules/pycrypto/default.nix
index 5da727a08db1..3cf877259ec5 100644
--- a/pkgs/development/python-modules/pycrypto/default.nix
+++ b/pkgs/development/python-modules/pycrypto/default.nix
@@ -11,9 +11,12 @@ buildPythonPackage rec {
 
   buildInputs = [ gmp ];
 
+  # error: AF_UNIX path too long
+  doCheck = !stdenv.isDarwin;
+
   meta = {
     homepage = "http://www.pycrypto.org/";
     description = "Python Cryptography Toolkit";
-    platforms = stdenv.lib.platforms.gnu;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
