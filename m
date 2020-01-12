From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postfix: reference nixosTests
Date: Sun, 12 Jan 2020 14:23:03 +0000
Message-ID: <77560.patch.ee29e96374cf@nixpkgs.nixlore.dev>
In-Reply-To: <77560@nixpkgs.nixlore.dev>
References: <77560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77560/commits/ee29e96374cfb6ac46265507767fec221eb55d32
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/postfix/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mail/postfix/default.nix b/pkgs/servers/mail/postfix/default.nix
index c0e6252a5518..60a976543d49 100644
--- a/pkgs/servers/mail/postfix/default.nix
+++ b/pkgs/servers/mail/postfix/default.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, fetchurl, makeWrapper, gnused, db, openssl, cyrus_sasl, libnsl
 , coreutils, findutils, gnugrep, gawk, icu, pcre, m4
 , buildPackages
+, nixosTests
 , withLDAP ? true, openldap
 , withPgSQL ? false, postgresql
 , withMySQL ? false, libmysqlclient
@@ -85,6 +86,8 @@ in stdenv.mkDerivation rec {
 
   installFlags = [ "install_root=installdir" ];
 
+  passthru.tests.dovecot = nixosTests.dovecot;
+
   postInstall = ''
     mkdir -p $out
     mv -v installdir/$out/* $out/
