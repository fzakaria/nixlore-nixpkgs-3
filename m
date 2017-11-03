From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt: add option to configure S/MIME and GnuPG
Date: Fri, 03 Nov 2017 20:57:27 +0000
Message-ID: <31207.patch.3daaf09c9efb@nixpkgs.nixlore.dev>
In-Reply-To: <31207@nixpkgs.nixlore.dev>
References: <31207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31207/commits/3daaf09c9efb30fc7e0b37b474b1c6a9c6db347d
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mutt/default.nix   | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
index b3a68a7fcb98..5d0ab27840bb 100644
--- a/pkgs/applications/networking/mailreaders/mutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/mutt/default.nix
@@ -1,12 +1,15 @@
-{ stdenv, fetchurl, ncurses, which, perl
+{ stdenv, fetchurl, fetchpatch, ncurses, which, perl
 , gdbm ? null
 , openssl ? null
 , cyrus_sasl ? null
+, gnupg ? null
 , gpgme ? null
 , kerberos ? null
 , headerCache  ? true
 , sslSupport   ? true
 , saslSupport  ? true
+, smimeSupport ? false
+, gpgSupport   ? false
 , gpgmeSupport ? true
 , imapSupport  ? true
 , withSidebar  ? true
@@ -16,7 +19,9 @@
 assert headerCache  -> gdbm       != null;
 assert sslSupport   -> openssl    != null;
 assert saslSupport  -> cyrus_sasl != null;
-assert gpgmeSupport -> gpgme      != null;
+assert smimeSupport -> openssl    != null;
+assert gpgSupport   -> gnupg      != null;
+assert gpgmeSupport -> gpgme      != null && openssl != null;
 
 with stdenv.lib;
 
@@ -29,9 +34,10 @@ stdenv.mkDerivation rec {
     sha256 = "1c8vv4anl555a03pbnwf8wnf0d8pcnd4p35y3q8f5ikkcflq76vl";
   };
 
-  patchPhase = optionalString (openssl != null) ''
-    sed -i 's#/usr/bin/openssl#${openssl}/bin/openssl#' smime_keys.pl
-  '';
+  patches = optional smimeSupport (fetchpatch {
+    url    = "https://sources.debian.net/src/mutt/1.7.2-1/debian/patches/misc/smime.rc.patch";
+    sha256 = "0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";
+  });
 
   buildInputs =
     [ ncurses which perl ]
@@ -64,6 +70,22 @@ stdenv.mkDerivation rec {
     ++ optional gssSupport  "--with-gss"
     ++ optional saslSupport "--with-sasl";
 
+  postPatch = optionalString (smimeSupport || gpgmeSupport) ''
+    sed -i 's#/usr/bin/openssl#${openssl}/bin/openssl#' smime_keys.pl
+  '';
+
+  postInstall = optionalString smimeSupport ''
+    # S/MIME setup
+    cp contrib/smime.rc $out/etc/smime.rc
+    sed -i 's#openssl#${openssl}/bin/openssl#' $out/etc/smime.rc
+    echo "source $out/etc/smime.rc" >> $out/etc/Muttrc
+  '' + optionalString gpgSupport ''
+    # GnuPG setup
+    cp contrib/gpg.rc $out/etc/gpg.rc
+    sed -i 's#\(command="\)gpg #\1${gnupg}/bin/gpg #' $out/etc/gpg.rc
+    echo "source $out/etc/gpg.rc" >> $out/etc/Muttrc
+  '';
+
   meta = {
     description = "A small but very powerful text-based mail client";
     homepage = http://www.mutt.org;
