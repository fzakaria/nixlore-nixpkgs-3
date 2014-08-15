From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mailutils-minimal: hardlink to /var/setuid-wrappers/sendmail
Date: Fri, 15 Aug 2014 14:46:20 +0000
Message-ID: <3614.patch.326f0c80f755@nixpkgs.nixlore.dev>
In-Reply-To: <3614@nixpkgs.nixlore.dev>
References: <3614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3614/commits/326f0c80f755296e513954d935793b7e1a0cc927
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mailutils-minimal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mailutils-minimal/default.nix b/pkgs/tools/networking/mailutils-minimal/default.nix
index e82506c1a113..aaf5db2b2660 100755
--- a/pkgs/tools/networking/mailutils-minimal/default.nix
+++ b/pkgs/tools/networking/mailutils-minimal/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, stdenv, gettext, gdbm, libtool, pam, readline
-, ncurses, gnutls, texinfo, gnum4, dejagnu, postfix }:
+, ncurses, gnutls, texinfo, gnum4, dejagnu }:
 
 /* TODO: Add GNU SASL, GNU GSSAPI, and FreeBidi.  */
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
      --disable-build-mimeview 
      --disable-build-mh
      --disable-virtual-domains
-     --with-path-sendmail=${postfix}/bin/sendmail
+     --with-path-sendmail=/var/setuid-wrappers/sendmail
   '';
   
   
