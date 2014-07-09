From: "Leon Waldman" <le.waldman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt_patched: Added nix expression for mutt with sidebar patch
Date: Wed, 09 Jul 2014 22:29:47 +0000
Message-ID: <3222.patch.0dda91979ebe@nixpkgs.nixlore.dev>
In-Reply-To: <3222@nixpkgs.nixlore.dev>
References: <3222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3222/commits/0dda91979ebe09dffe724e91143f44885a5583a9
X-GitHub-Login: waldman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mailreaders/mutt_patched/default.nix      | 70 +++++++++++++++++++
 .../mailreaders/mutt_patched/mailpath.patch   | 12 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 84 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/mutt_patched/default.nix
 create mode 100644 pkgs/applications/networking/mailreaders/mutt_patched/mailpath.patch

diff --git a/pkgs/applications/networking/mailreaders/mutt_patched/default.nix b/pkgs/applications/networking/mailreaders/mutt_patched/default.nix
new file mode 100644
index 000000000000..989f62de6ddd
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mutt_patched/default.nix
@@ -0,0 +1,70 @@
+{ stdenv, fetchurl, fetchpatch, ncurses, which, perl, automake113x, autoconf
+, sslSupport ? true
+, imapSupport ? true
+, headerCache ? true
+, saslSupport ? true
+, gpgmeSupport ? true
+, gdbm ? null
+, openssl ? null
+, cyrus_sasl ? null
+, gpgme ? null
+}:
+
+assert headerCache -> gdbm != null;
+assert sslSupport -> openssl != null;
+assert saslSupport -> cyrus_sasl != null;
+
+let
+  version = "1.5.23";
+in
+stdenv.mkDerivation rec {
+  name = "mutt_patched-${version}";
+  
+  src = fetchurl {
+    url = "mirror://sourceforge/mutt/mutt-${version}.tar.gz";
+    sha256 = "0dzx4qk50pjfsb6cs5jahng96a52k12f7pm0sc78iqdrawg71w1s";
+  };
+
+  # Adding the sidebar
+  # patches = [ ./sidebar.patch ];
+  patches = [(fetchpatch {
+    url = http://lunar-linux.org/~tchan/mutt/patch-1.5.23.sidebar.20140412.txt;
+    sha256 = "0bq556sycl0qkr5vg5c3l16bh2bifqc2j7d64n4hw19q0ba2b45w";
+  })];
+
+  buildInputs = [
+    ncurses which perl automake113x autoconf
+    (if headerCache then gdbm else null)
+    (if sslSupport then openssl else null)
+    (if saslSupport then cyrus_sasl else null)
+    (if gpgmeSupport then gpgme else null)
+  ];
+  
+  configureFlags = [
+    "--with-mailpath=" "--enable-smtp"
+
+    # This allows calls with "-d N", that output debug info into ~/.muttdebug*
+    "--enable-debug"
+
+    "--enable-pop" "--enable-imap"
+
+    # The next allows building mutt without having anything setgid
+    # set by the installer, and removing the need for the group 'mail'
+    # I set the value 'mailbox' because it is a default in the configure script
+    "--with-homespool=mailbox"
+    (if headerCache then "--enable-hcache" else "--disable-hcache")
+    (if sslSupport then "--with-ssl" else "--without-ssl")
+    (if imapSupport then "--enable-imap" else "--disable-imap")
+    (if saslSupport then "--with-sasl" else "--without-sasl")
+    (if gpgmeSupport then "--enable-gpgme" else "--disable-gpgme")
+  ];
+
+  meta = with stdenv.lib; {
+    description = "A small but very powerful text-based mail client";
+    homepage = http://www.mutt.org;
+    license = "GPLv2+";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ the-kenny ];
+  };
+}
+
diff --git a/pkgs/applications/networking/mailreaders/mutt_patched/mailpath.patch b/pkgs/applications/networking/mailreaders/mutt_patched/mailpath.patch
new file mode 100644
index 000000000000..3fb9c7a5f7f9
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mutt_patched/mailpath.patch
@@ -0,0 +1,12 @@
+diff -r 8f62001989cc configure.ac
+--- a/configure.ac	Sat Feb 08 10:24:22 2014 -0800
++++ b/configure.ac	Wed Jul 02 12:34:40 2014 +0200
+@@ -473,6 +473,8 @@
+                                 mutt_cv_mailpath=/usr/spool/mail
+                         elif test -d /usr/mail; then
+                                 mutt_cv_mailpath=/usr/mail
++                        elif test -d /tmp; then
++                               mutt_cv_mailpath=/tmp
+                         fi])
+                 ])
+         if test "$mutt_cv_mailpath" = no; then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3714770c5f5..920c3bd1692f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9242,6 +9242,8 @@ let
 
   mutt = callPackage ../applications/networking/mailreaders/mutt { };
 
+  mutt_patched = callPackage ../applications/networking/mailreaders/mutt_patched { };
+
   pcmanfm = callPackage ../applications/misc/pcmanfm { };
 
   ruby_gpgme = callPackage ../development/libraries/ruby_gpgme {
