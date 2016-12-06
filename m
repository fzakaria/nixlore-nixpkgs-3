From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove mutt-kz: deprecated in favor of neomutt
Date: Tue, 06 Dec 2016 21:00:41 +0000
Message-ID: <20952.patch.4fb8b62e0e38@nixpkgs.nixlore.dev>
In-Reply-To: <20952@nixpkgs.nixlore.dev>
References: <20952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20952/commits/4fb8b62e0e38a710460015d91663ea0e0c86e5e3
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/mutt-kz/default.nix           | 64 -------------------
 1 file changed, 64 deletions(-)
 delete mode 100644 pkgs/applications/networking/mailreaders/mutt-kz/default.nix

diff --git a/pkgs/applications/networking/mailreaders/mutt-kz/default.nix b/pkgs/applications/networking/mailreaders/mutt-kz/default.nix
deleted file mode 100644
index 5cd0ef9f7a44..000000000000
--- a/pkgs/applications/networking/mailreaders/mutt-kz/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ stdenv, fetchurl, ncurses, which, perl, autoreconfHook, autoconf, automake, notmuch
-, sslSupport ? true
-, imapSupport ? true
-, headerCache ? true
-, saslSupport ? true
-, gpgmeSupport ? true
-, gdbm ? null
-, openssl ? null
-, cyrus_sasl ? null
-, gpgme ? null
-}:
-
-assert headerCache -> gdbm != null;
-assert sslSupport -> openssl != null;
-assert saslSupport -> cyrus_sasl != null;
-assert gpgmeSupport -> gpgme != null;
-
-let
-  version = "1.5.23.1";
-in
-stdenv.mkDerivation rec {
-  name = "mutt-kz-${version}";
-
-  src = fetchurl {
-    url = "https://github.com/karelzak/mutt-kz/archive/v${version}.tar.gz";
-    sha256 = "01k4hrf8x2100pcqnrm61mm1x0pqi2kr3rx22k5hwvbs1wh8zyhz";
-  };
-
-  buildInputs = with stdenv.lib;
-    [ ncurses which perl autoreconfHook autoconf automake notmuch]
-    ++ optional headerCache gdbm
-    ++ optional sslSupport openssl
-    ++ optional saslSupport cyrus_sasl
-    ++ optional gpgmeSupport gpgme;
-
-configureFlags = [
-    "--with-mailpath=" "--enable-smtp"
-
-    # This allows calls with "-d N", that output debug info into ~/.muttdebug*
-    "--enable-debug"
-
-    "--enable-pop" "--enable-imap"
-
-    "--enable-notmuch"
-
-    # The next allows building mutt without having anything setgid
-    # set by the installer, and removing the need for the group 'mail'
-    # I set the value 'mailbox' because it is a default in the configure script
-    "--with-homespool=mailbox"
-    (if headerCache then "--enable-hcache" else "--disable-hcache")
-    (if sslSupport then "--with-ssl" else "--without-ssl")
-    (if imapSupport then "--enable-imap" else "--disable-imap")
-    (if saslSupport then "--with-sasl" else "--without-sasl")
-    (if gpgmeSupport then "--enable-gpgme" else "--disable-gpgme")
-  ];
-
-  meta = with stdenv.lib; {
-    description = "A small but very powerful text-based mail client, forked to support notmuch";
-    homepage = https://github.com/karelzak/mutt-kz/;
-    license = stdenv.lib.licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ magnetophon ];
-  };
-}
