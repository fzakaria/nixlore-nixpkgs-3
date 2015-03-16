From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cleanup comments
Date: Mon, 16 Mar 2015 16:53:24 +0000
Message-ID: <6836.patch.6798ea2916ef@nixpkgs.nixlore.dev>
In-Reply-To: <6836@nixpkgs.nixlore.dev>
References: <6836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6836/commits/6798ea2916efc7a18bd91da82021bca0c5cd9285
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mutt-kz/default.nix        | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/mutt-kz/default.nix b/pkgs/applications/networking/mailreaders/mutt-kz/default.nix
index a88446e43658..a162df9f33b2 100644
--- a/pkgs/applications/networking/mailreaders/mutt-kz/default.nix
+++ b/pkgs/applications/networking/mailreaders/mutt-kz/default.nix
@@ -8,7 +8,6 @@
 , openssl ? null
 , cyrus_sasl ? null
 , gpgme ? null
-#, withSidebar ? false
 }:
 
 assert headerCache -> gdbm != null;
@@ -34,9 +33,6 @@ stdenv.mkDerivation rec {
     ++ optional saslSupport cyrus_sasl
     ++ optional gpgmeSupport gpgme;
 
-#  nativeBuildInputs = stdenv.lib.optional withSidebar autoreconfHook;
-
-
 configureFlags = [
     "--with-mailpath=" "--enable-smtp"
 
@@ -58,13 +54,6 @@ configureFlags = [
     (if gpgmeSupport then "--enable-gpgme" else "--disable-gpgme")
   ];
 
-  # Adding the sidebar
-  /*patches = [] ++*/
-    /*(stdenv.lib.optional withSidebar (fetchurl {*/
-      /*url = http://lunar-linux.org/~tchan/mutt/patch-1.5.23.sidebar.20140412.txt;*/
-      /*sha256 = "1i2r7dj0pd1k0z3jjxn2szi6sf0k28i8dwhr4f65pn8r2lh3wisz";*/
-    /*}));*/
-
   meta = with stdenv.lib; {
     description = "A small but very powerful text-based mail client, forked to support notmuch";
     homepage = https://github.com/karelzak/mutt-kz/;
