From: "Matthias C. M. Troffaes" <matthias.troffaes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libssh2: fix shared library build under mingw
Date: Thu, 12 Nov 2015 15:33:37 +0000
Message-ID: <10987.patch.d583c1656831@nixpkgs.nixlore.dev>
In-Reply-To: <10987@nixpkgs.nixlore.dev>
References: <10987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10987/commits/d583c165683122fb5fd04e3463c8ca7b23edd98b
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libssh2/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libssh2/default.nix b/pkgs/development/libraries/libssh2/default.nix
index 2bd7950751bd..5e12ea734c18 100644
--- a/pkgs/development/libraries/libssh2/default.nix
+++ b/pkgs/development/libraries/libssh2/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurlBoot, openssl, zlib}:
+{stdenv, fetchurlBoot, openssl, zlib, windows}:
 
 stdenv.mkDerivation rec {
   name = "libssh2-1.6.0";
@@ -10,6 +10,21 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ openssl zlib ];
 
+  crossAttrs = {
+    # link against cross-built libraries
+    configureFlags = [
+      "--with-openssl"
+      "--with-libssl-prefix=${openssl.crossDrv}"
+      "--with-libz"
+      "--with-libz-prefix=${zlib.crossDrv}"
+    ];
+  } // stdenv.lib.optionalAttrs (stdenv.cross.libc == "msvcrt") {
+    # mingw needs import library of ws2_32 to build the shared library
+    preConfigure = ''
+      export LDFLAGS="-L${windows.mingw_w64}/lib $LDFLAGS"
+    '';
+  };
+
   meta = {
     description = "A client-side C library implementing the SSH2 protocol";
     homepage = http://www.libssh2.org;
