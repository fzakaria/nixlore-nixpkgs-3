From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl: fix mingw cross build by disabling patch
Date: Sun, 12 Aug 2012 16:30:51 +0000
Message-ID: <97.patch.66a9ed31d738@nixpkgs.nixlore.dev>
In-Reply-To: <97@nixpkgs.nixlore.dev>
References: <97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97/commits/66a9ed31d7388876dc9b4dee08bd87c393a21ec9
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

improve exception message, comment that parallel building seems to work
but doesn't yield much faster builds
---
 pkgs/development/libraries/openssl/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index cd164b13f8e3..c6aeb21d131e 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -3,20 +3,22 @@
 let
   name = "openssl-1.0.0i";
 
+  inherit (stdenv.lib) elem optional optionals attrByPath;
+
   opensslCrossSystem = stdenv.lib.attrByPath [ "openssl" "system" ]
-    (throw "openssl needs its platform name cross building" null)
+    (throw "openssl needs its platform name when cross building" null)
     stdenv.cross;
 
   patchesCross = isCross:
-    [ # Allow the location of the X509 certificate file (the CA
+    (optional (!isCross || !elem opensslCrossSystem ["mingw" "mingw64"])
+      # Allow the location of the X509 certificate file (the CA
       # bundle) to be set through the environment variable
       # ‘OPENSSL_X509_CERT_FILE’.  This is necessary because the
       # default location ($out/ssl/cert.pem) doesn't exist, and
       # hardcoding something like /etc/ssl/cert.pem is impure and
       # cannot be overriden per-process.  For security, the
       # environment variable is ignored for setuid binaries.
-      ./cert-file.patch
-    ]
+      ./cert-file.patch)
 
     ++ stdenv.lib.optionals (isCross && opensslCrossSystem == "hurd-x86")
          [ ./cert-file-path-max.patch # merge with `cert-file.patch' eventually
@@ -38,6 +40,9 @@ stdenv.mkDerivation {
     sha1 = "b7aa11cbd7d264c2b1f44e3d55b334fb33f7b674";
   };
 
+  # doesn't make a difference:
+  # enableParalellBuilding = true;
+
   patches = patchesCross false;
 
   buildNativeInputs = [ perl ];
