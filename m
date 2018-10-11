From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox, nss: enable SSLKEYLOGFILE option
Date: Thu, 11 Oct 2018 10:15:23 +0000
Message-ID: <48204.patch.5706bd3a4084@nixpkgs.nixlore.dev>
In-Reply-To: <48204@nixpkgs.nixlore.dev>
References: <48204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48204/commits/5706bd3a4084eb19b482b891da9c57a2b42e6e5d
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Key_Log_Format:

> Note: starting with NSS 3.24 (used by Firefox 48 and 49 only), the
> SSLKEYLOGFILE approach is disabled by default for optimized builds
> using the Makefile (those using gyp via build.sh are not affected).
> Distributors can re-enable it at compile time though (using the
> NSS_ALLOW_SSLKEYLOGFILE=1 make variable) which is done for the
> official Firefox binaries. (See bug 1188657.) Notably, Debian does not
> have this option enabled, see Debian bug 842292.

This patch fixes that, and allows other programs to also use this
options as they desire, with the `allowSSLKeylogFile` on the nss
package.

(NOTE: this option is NOT enabled by default on Firefox, the user
specifically has to set the SSLKEYLOGFILE environment variable!)
---
 pkgs/development/libraries/nss/default.nix |  5 +++--
 pkgs/top-level/all-packages.nix            | 10 ++++++++++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
index 3089e6da23ae..d6ca412c2364 100644
--- a/pkgs/development/libraries/nss/default.nix
+++ b/pkgs/development/libraries/nss/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, nspr, perl, zlib, sqlite, fixDarwinDylibNames }:
+{ stdenv, fetchurl, nspr, perl, zlib, sqlite, fixDarwinDylibNames, allowSSLKeylogFile ? false }:
 
 let
   nssPEM = fetchurl {
@@ -51,7 +51,8 @@ in stdenv.mkDerivation rec {
     "USE_SYSTEM_ZLIB=1"
     "NSS_USE_SYSTEM_SQLITE=1"
   ] ++ stdenv.lib.optional stdenv.is64bit "USE_64=1"
-    ++ stdenv.lib.optional stdenv.isDarwin "CCC=clang++";
+    ++ stdenv.lib.optional stdenv.isDarwin "CCC=clang++"
+    ++ stdenv.lib.optional allowSSLKeylogFile "NSS_ALLOW_SSLKEYLOGFILE=1";
 
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8fd9e855f7e..ab8369c4bb8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16667,6 +16667,16 @@ with pkgs;
                                             Kerberos AVFoundation MediaToolbox
                                             CoreLocation Foundation AddressBook;
       inherit (darwin) libobjc;
+
+      # See https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS/Key_Log_Format:
+      # > Note: starting with NSS 3.24 (used by Firefox 48 and 49 only), the
+      # > SSLKEYLOGFILE approach is disabled by default for optimized builds using
+      # > the Makefile (those using gyp via build.sh are not affected).
+      # > Distributors can re-enable it at compile time though (using the
+      # > NSS_ALLOW_SSLKEYLOGFILE=1 make variable) which is done for the official
+      # > Firefox binaries. (See bug 1188657.) Notably, Debian does not have this
+      # > option enabled, see Debian bug 842292.
+      nss = nss.override { allowSSLKeylogFile = true; };
     };
   });
 
