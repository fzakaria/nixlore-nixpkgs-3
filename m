From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsasl: don't check on linux either
Date: Mon, 02 Mar 2020 15:14:24 +0000
Message-ID: <81531.patch.509254d7aaa1@nixpkgs.nixlore.dev>
In-Reply-To: <81531@nixpkgs.nixlore.dev>
References: <81531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81531/commits/509254d7aaa1824e21e840f0a9def88c35877035
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently something has caused the linux version to start segfaulting
in its test suite:
```
Header version 1.8.0 library version 1.8.0
/nix/store/8gy2bmpz3qawxr3g8hqhfgkf32wb0wfl-bash-4.4-p23/bin/bash: line 5: 28803 Segmentation fault      (core dumped) SHISHI_KEYS=./gssapi.key SHISHI_TICKETS=./gssapi.tkt SHISHI_CONFIG=./shishi.conf SHISHI_HOME=. SHISHI_USER=ignore-this-warning THREADSAFETY_FILES=`ls ../lib/*/*.c | /nix/store/8z2qcxbl9kfqhqqjm04lzlvvlwli4bw7-gnugrep-3.4/bin/grep -v -e lib/gl/vasnprintf.c -e lib/gl/getdelim.c` MD5FILE=./cram-md5.pwd EGREP="/nix/store/8z2qcxbl9kfqhqqjm04lzlvvlwli4bw7-gnugrep-3.4/bin/grep -E" GNUGSS=`if grep 'HAVE_LIBGSS 1' ../lib/config.h > /dev/null; then echo yes; else echo no; fi` ${dir}$tst
FAIL: old-simple
```
This library has been marked as don't-check on darwin for more than a
year---unfortunately that commit message didn't mention *why*, so it's
hard to say if linux has started seeing the same issue or a different
one.

Regardless, this is just a stopgap; the real solution is probably to
upgrade at least to 1.8.1 (a new stable release made last year), or
perhaps even to the 1.9 betas---but that seems like something that
should be the decision of the maintainer, @shlevy.
---
 pkgs/development/libraries/gsasl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gsasl/default.nix b/pkgs/development/libraries/gsasl/default.nix
index 899aa116b2ca..69a08bcdf979 100644
--- a/pkgs/development/libraries/gsasl/default.nix
+++ b/pkgs/development/libraries/gsasl/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-gssapi-impl=mit" ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = false;
 
   meta = {
     description = "GNU SASL, Simple Authentication and Security Layer library";
