From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] openssl: Set CC to gcc for cross-builds.
Date: Sun, 12 Apr 2015 06:45:21 +0000
Message-ID: <7334.patch.199613292016@nixpkgs.nixlore.dev>
In-Reply-To: <7334@nixpkgs.nixlore.dev>
References: <7334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7334/commits/1996132920166b1c90eb28b86d536bc43d4f1b84
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already set a cross-compile prefix via a configure script option, so
if we have a CC which includes the prefix as well, we'll end up having
things such as x86_64-w64-mingw32-x86_64-w64-mingw32-gcc. And that's
obviously not what we want.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/openssl/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 7255e91f282d..70c57c3fa58d 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation {
     preConfigure=''
       # It's configure does not like --build or --host
       export configureFlags="--libdir=lib --cross-compile-prefix=${stdenv.cross.config}- shared ${opensslCrossSystem}"
+      export CC=gcc
     '';
 
     postInstall = ''
@@ -100,8 +101,6 @@ stdenv.mkDerivation {
       rm $out/bin/c_rehash $out/ssl/misc/CA.pl $out/ssl/misc/tsget
     '';
     configureScript = "./Configure";
-  } // stdenv.lib.optionalAttrs (opensslCrossSystem == "darwin64-x86_64-cc") {
-    CC = "gcc";
   };
 
   meta = {
