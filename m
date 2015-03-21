From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httping: enable ncurses+openssl+fftw, update to 2.4
Date: Sat, 21 Mar 2015 21:42:49 +0000
Message-ID: <6923.patch.aa122601c555@nixpkgs.nixlore.dev>
In-Reply-To: <6923@nixpkgs.nixlore.dev>
References: <6923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6923/commits/aa122601c555e413e7024bedf606d7a84987a992
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httping/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/httping/default.nix b/pkgs/tools/networking/httping/default.nix
index 7e9906e7971a..daf9812ab939 100644
--- a/pkgs/tools/networking/httping/default.nix
+++ b/pkgs/tools/networking/httping/default.nix
@@ -1,16 +1,23 @@
-{ stdenv, fetchurl, gettext }:
+{ stdenv, fetchurl, gettext, openssl, ncurses, fftw }:
 
 stdenv.mkDerivation rec {
   name = "httping-${version}";
 
-  version = "2.3.4";
+  version = "2.4";
 
   src = fetchurl {
-    url = "http://www.vanheusden.com/httping/httping-2.3.4.tgz";
-    sha256 = "1hkbhdxb0phrvrddx9kcfpqlzm41xv9jvy82nfkqa7bb0v5p2qd7";
+    url = "http://www.vanheusden.com/httping/httping-2.4.tgz";
+    sha256 = "dab59f02b08bfbbc978c005bb16d2db6fe21e1fc841fde96af3d497ddfc82084";
   };
 
-  buildInputs = [ gettext ];
+  buildInputs = [ gettext openssl ncurses fftw ];
+
+  configureFlags = [
+    "--with-tfo"
+    "--with-ncurses"
+    "--with-openssl"
+    "--with-fftw3"
+  ];
 
   makeFlags = [
     "DESTDIR=$(out)"
@@ -20,7 +27,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://www.vanheusden.com/httping";
     description = "ping for HTTP requests";
-    maintainers = with stdenv.lib.maintainers; [ rickynils ];
+    maintainers = with stdenv.lib.maintainers; [ rickynils np ];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
