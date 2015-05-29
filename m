From: "Alexander V. Nikolaev" <avn@daemon.hole.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krb5: keep bin/krb5-config in libkrb5
Date: Fri, 29 May 2015 15:21:37 +0000
Message-ID: <8061.patch.eb261e3ce20e@nixpkgs.nixlore.dev>
In-Reply-To: <8061@nixpkgs.nixlore.dev>
References: <8061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8061/commits/eb261e3ce20ed55ccf4dc925cae875bdf0e7ba61
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also keep bin/compile_et, not sure how it important. compile_et need
some more work on it,
---
 pkgs/development/libraries/kerberos/krb5.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index c60ff03aa67a..22c69b72a62a 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, perl
-, yacc, bootstrap_cmds
+, yacc, gawk, bootstrap_cmds
 
 # Optional Dependencies
 , libedit ? null, readline ? null, ncurses ? null, libverto ? null
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
+    "AWK=${gawk}/bin/gawk"
     (mkOther                                "sysconfdir"          "/etc")
     (mkOther                                "localstatedir"       "/var")
     (mkEnable false                         "athena"              null)
@@ -110,7 +111,9 @@ stdenv.mkDerivation rec {
     (cd include; make install)
     (cd lib; make install)
     (cd build-tools; make install)
-    rm -rf $out/{bin,sbin,share}
+
+    # we should keep $out/bin due  bin/krb5-config
+    rm -rf $out/{sbin,share/man}
   '';
 
   enableParallelBuilding = true;
