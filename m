From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] krb5: remove static handling
Date: Sun, 24 Feb 2019 07:48:46 +0000
Message-ID: <56281.patch.a44937bd01bb@nixpkgs.nixlore.dev>
In-Reply-To: <56281@nixpkgs.nixlore.dev>
References: <56281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56281/commits/a44937bd01bbd02550d70ec0e952c2e2bf194b3a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This never worked due to krb5 using dynamic linking for plugin
functionality. No reason in falsely advertisting this works. See this
thread for more discussion:

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=439039
---
 pkgs/development/libraries/kerberos/krb5.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index 208f294aef7e..8e3076f0f2d9 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -3,9 +3,6 @@
 
 # Extra Arguments
 , type ? ""
-# This is called "staticOnly" because krb5 does not support
-# builting both static and shared, see below.
-, staticOnly ? false
 }:
 
 let
@@ -25,9 +22,6 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
 
   configureFlags = [ "--with-tcl=no" "--localstatedir=/var/lib"]
-    # krb5's ./configure does not allow passing --enable-shared and --enable-static at the same time.
-    # See https://bbs.archlinux.org/viewtopic.php?pid=1576737#p1576737
-    ++ optional staticOnly [ "--enable-static" "--disable-shared" ]
     ++ optional stdenv.isFreeBSD ''WARN_CFLAGS=""''
     ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform)
        [ "krb5_cv_attr_constructor_destructor=yes,yes"
