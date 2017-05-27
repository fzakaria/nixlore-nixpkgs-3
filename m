From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dkimproxy: simplify by using mkDerivation
Date: Sat, 27 May 2017 09:17:34 +0000
Message-ID: <26147.patch.1142ffda9443@nixpkgs.nixlore.dev>
In-Reply-To: <26147@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147/commits/1142ffda9443dbc6c25522c1cc8542f9d31b0026
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dkimproxy/default.nix | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/servers/mail/dkimproxy/default.nix b/pkgs/servers/mail/dkimproxy/default.nix
index d9c4819cebad..a0c77e011eb5 100644
--- a/pkgs/servers/mail/dkimproxy/default.nix
+++ b/pkgs/servers/mail/dkimproxy/default.nix
@@ -1,10 +1,10 @@
-{ stdenv, buildPerlPackage, fetchurl, Error, MailDKIM, MIMEtools, NetServer}:
+{ stdenv, perl, fetchurl, Error, MailDKIM, MIMEtools, NetServer}:
 
 let
   pkg = "dkimproxy";
   version = "1.4.1";
 in
-buildPerlPackage rec {
+stdenv.mkDerivation rec {
   name = "${pkg}-${version}";
 
   src = fetchurl {
@@ -12,25 +12,14 @@ buildPerlPackage rec {
     sha256 = "1gc5c7lg2qrlck7b0lvjfqr824ch6jkrzkpsn0gjvlzg7hfmld75";
   };
 
+  buildInputs = [ perl ];
   propagatedBuildInputs = [ Error MailDKIM MIMEtools NetServer ];
 
-  # Disable all things adapted to library perl packages
-  doCheck = false;
-  outputs = [ "out" ];
-
-  # Use "normal" build setup
-  configurePhase = ''
-    ./configure --prefix=$out
-  '';
-  installPhase = ''
-    make install
-  '';
-
-  meta = {
+  meta = with stdenv.lib; {
     description = "SMTP-proxy that signs and/or verifies emails";
     homepage = http://dkimproxy.sourceforge.net/;
-    license = stdenv.lib.licenses.gpl2Plus;
+    license = licenses.gpl2Plus;
     maintainers = [ ];
-    platforms = stdenv.lib.platforms.all;
+    platforms = platforms.all;
   };
 }
