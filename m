From: "Rickard Nilsson" <rickynils@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] dovecot_2: Enable LDAP support.
Date: Tue, 31 Jul 2012 16:20:29 +0000
Message-ID: <76.patch.18b12b553aaf@nixpkgs.nixlore.dev>
In-Reply-To: <76@nixpkgs.nixlore.dev>
References: <76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76/commits/18b12b553aaf33bfe5c7df3b6e7be11e7cfbecf3
X-GitHub-Login: rizsotto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dovecot/2.x.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/2.x.nix b/pkgs/servers/mail/dovecot/2.x.nix
index d500e5c9bd5d..1b4fbe7c7cc2 100644
--- a/pkgs/servers/mail/dovecot/2.x.nix
+++ b/pkgs/servers/mail/dovecot/2.x.nix
@@ -1,9 +1,9 @@
-{stdenv, fetchurl, openssl, pam, bzip2, zlib}:
+{stdenv, fetchurl, openssl, pam, bzip2, zlib, inotifyTools, openldap}:
 
 stdenv.mkDerivation rec {
   name = "dovecot-2.1.8";
 
-  buildInputs = [openssl pam bzip2 zlib];
+  buildInputs = [openssl pam bzip2 zlib inotifyTools openldap];
 
   src = fetchurl {
     url = "http://dovecot.org/releases/2.1/${name}.tar.gz";
@@ -12,7 +12,10 @@ stdenv.mkDerivation rec {
 
   # It will hardcode this for /var/lib/dovecot.
   # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=626211
-  configureFlags = [ "--localstatedir=/var" ];
+  configureFlags = [
+    "--localstatedir=/var"
+    "--with-ldap"
+  ];
 
   meta = {
     homepage = http://dovecot.org/;
