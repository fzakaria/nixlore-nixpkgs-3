From: "leenaars" <michiel.ml@nlnet.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendkim: 2.4.3 > 2.10.3
Date: Fri, 11 Dec 2015 17:01:18 +0000
Message-ID: <11639.patch.3ade7b690eb5@nixpkgs.nixlore.dev>
In-Reply-To: <11639@nixpkgs.nixlore.dev>
References: <11639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11639/commits/3ade7b690eb597f68e60ece03e650dbfc2aa4626
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added some metadata as well.
---
 pkgs/development/libraries/opendkim/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/opendkim/default.nix b/pkgs/development/libraries/opendkim/default.nix
index 5dfd87c4d84d..d84f9e755100 100644
--- a/pkgs/development/libraries/opendkim/default.nix
+++ b/pkgs/development/libraries/opendkim/default.nix
@@ -1,13 +1,21 @@
-{stdenv, fetchurl, openssl, libmilter}:
+{stdenv, fetchurl, openssl, libmilter, libbsd}:
 
 stdenv.mkDerivation rec {
-  name = "opendkim-2.4.3";
+  name = "opendkim-2.10.3";
   src = fetchurl {
     url = "mirror://sourceforge/opendkim/files/${name}.tar.gz";
-    sha256 = "01h97h012gcp8rimjbc9mrv4759cnw4flb42ddiady1bmb2p7vy3";
+    sha256 = "06v8bqhh604sz9rh5bvw278issrwjgc4h1wx2pz9a84lpxbvm823";
   };
 
   configureFlags="--with-openssl=${openssl} --with-milter=${libmilter}";
 
-  buildInputs = [openssl libmilter];
+  buildInputs = [openssl libmilter libbsd];
+  
+  meta = {
+    description = "C library for producing DKIM-aware applications and an open source milter for providing DKIM service";
+    homepage = http://opendkim.org/;
+    maintainers = [ ];
+    platforms = with stdenv.lib.platforms; all;
+  };
+
 }
