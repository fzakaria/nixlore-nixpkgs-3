From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mailutils-minimal: sendmail path configurable
Date: Fri, 15 Aug 2014 14:46:21 +0000
Message-ID: <3614.patch.564b63358e82@nixpkgs.nixlore.dev>
In-Reply-To: <3614@nixpkgs.nixlore.dev>
References: <3614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3614/commits/564b63358e821e40fda88c8816e693ff2ed22221
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mailutils-minimal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mailutils-minimal/default.nix b/pkgs/tools/networking/mailutils-minimal/default.nix
index aaf5db2b2660..5fcb95b74f0f 100755
--- a/pkgs/tools/networking/mailutils-minimal/default.nix
+++ b/pkgs/tools/networking/mailutils-minimal/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, stdenv, gettext, gdbm, libtool, pam, readline
-, ncurses, gnutls, texinfo, gnum4, dejagnu }:
+, ncurses, gnutls, texinfo, gnum4, dejagnu, sendmailPath ? "/var/setuid-wrappers/sendmail" }:
 
 /* TODO: Add GNU SASL, GNU GSSAPI, and FreeBidi.  */
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
      --disable-build-mimeview 
      --disable-build-mh
      --disable-virtual-domains
-     --with-path-sendmail=/var/setuid-wrappers/sendmail
+     --with-path-sendmail=${sendmailPath}
   '';
   
   
