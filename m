From: "toogley" <toogley@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neomutt: 2017-12-08 -> 2017-12-15
Date: Sun, 10 Dec 2017 21:35:00 +0000
Message-ID: <32546.patch.daf0293fcf50@nixpkgs.nixlore.dev>
In-Reply-To: <32546@nixpkgs.nixlore.dev>
References: <32546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32546/commits/daf0293fcf5027fa92cdf8f5acaa3e65c4ce03ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add nullmailer as optional dependency
* add lua as optional dependency
---
 .../mailreaders/neomutt/default.nix           | 47 ++++++++++---------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
index 8704961270df..09ac25020cfc 100644
--- a/pkgs/applications/networking/mailreaders/neomutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/neomutt/default.nix
@@ -1,6 +1,9 @@
-{ stdenv, fetchFromGitHub, which, autoreconfHook, makeWrapper, writeScript,
+{ stdenv, fetchFromGitHub, which, makeWrapper, writeScript, gettext,
 ncurses, perl , cyrus_sasl, gss, gpgme, kerberos, libidn, notmuch, openssl,
-lmdb, libxslt, docbook_xsl, docbook_xml_dtd_42, mime-types }:
+lmdb, libxslt, docbook_xsl, docbook_xml_dtd_42, mime-types
+, nullmailer ? null
+, withLua ? false, lua52Packages
+}:
 
 let
   muttWrapper = writeScript "mutt" ''
@@ -15,24 +18,26 @@ let
   '';
 
 in stdenv.mkDerivation rec {
-  version = "20171208";
+  version = "20171215";
   name = "neomutt-${version}";
 
   src = fetchFromGitHub {
     owner  = "neomutt";
     repo   = "neomutt";
     rev    = "neomutt-${version}";
-    sha256 = "1fn28q4akfz0nq3ysp8n53j8yqp2mx6yhbvb59c4zm6zgd4qzgp1";
+    sha256 = "1c7vjl5cl0k41vrxp6l1sj72idz70r2rgaxa2m1yir6zb6qsrsd8";
   };
 
   buildInputs = [
     cyrus_sasl gss gpgme kerberos libidn ncurses
-    notmuch openssl perl lmdb
+    notmuch openssl perl lmdb gettext
     mime-types
-  ];
+    nullmailer # default to null, so its optional.
+  ] ++ stdenv.lib.optional withLua [ lua52Packages.lua ];
+
 
   nativeBuildInputs = [
-    autoreconfHook docbook_xsl docbook_xml_dtd_42 libxslt.bin which makeWrapper
+    docbook_xsl docbook_xml_dtd_42 libxslt.bin which makeWrapper
   ];
 
   enableParallelBuilding = true;
@@ -51,27 +56,26 @@ in stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-    "--enable-debug"
-    "--enable-gpgme"
-    "--enable-notmuch"
-    "--with-curses"
-    "--with-gss"
+    "--with-ui=ncurses"
+    "--debug"
+    "--gss"
+    "--idn"
+    "--gpgme"
+    "--homespool=1"
     "--with-homespool=mailbox"
-    "--with-idn"
-    "--with-lmdb"
-    "--with-mailpath="
-    "--with-sasl"
-    "--with-ssl"
-
-    # Look in $PATH at runtime, instead of hardcoding /usr/bin/sendmail
-    "ac_cv_path_SENDMAIL=sendmail"
-  ];
+    "--ssl"
+    "--sasl"
+    "--notmuch"
+    "--lmdb"
+  ] ++ stdenv.lib.optional withLua ["--lua" "--with-lua=${lua52Packages.lua}" ];
 
   # Fix missing libidn in mutt;
   # this fix is ugly since it links all binaries in mutt against libidn
   # like pgpring, pgpewrap, ...
   NIX_LDFLAGS = "-lidn";
 
+  configureScript = "./configure";
+
   postInstall = ''
     cp ${muttWrapper} $out/bin/mutt
     wrapProgram "$out/bin/neomutt" --prefix PATH : "$out/lib/neomutt"
@@ -85,3 +89,4 @@ in stdenv.mkDerivation rec {
     platforms   = platforms.unix;
   };
 }
+
