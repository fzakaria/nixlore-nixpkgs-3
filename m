From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rspamd: enable hyperscan
Date: Thu, 08 Nov 2018 16:07:37 +0000
Message-ID: <49915.patch.b73b02255edd@nixpkgs.nixlore.dev>
In-Reply-To: <49915@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915/commits/b73b02255edde30d9c4f21c2afd05c27ad266074
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/rspamd/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/rspamd/default.nix b/pkgs/servers/mail/rspamd/default.nix
index 12777eb49f08..ae1dc4312630 100644
--- a/pkgs/servers/mail/rspamd/default.nix
+++ b/pkgs/servers/mail/rspamd/default.nix
@@ -1,11 +1,14 @@
 { stdenv, lib, fetchFromGitHub, cmake, perl
 , file, glib, libevent, luajit, openssl, pcre, pkgconfig, sqlite, ragel, icu
-, libfann, gd, jemalloc, openblas
+, hyperscan, libfann, gd, jemalloc, openblas
 , withFann ? true
 , withGd ? false
 , withBlas ? true
+, withHyperscan ? stdenv.isx86_64
 }:
 
+assert withHyperscan -> stdenv.isx86_64;
+
 let libmagic = file;  # libmagic provided by file package ATM
 in
 
@@ -24,6 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ glib libevent libmagic luajit openssl pcre sqlite ragel icu jemalloc ]
     ++ lib.optional withFann libfann
     ++ lib.optional withGd gd
+    ++ lib.optional withHyperscan hyperscan
     ++ lib.optional withBlas openblas;
 
   cmakeFlags = [
@@ -34,6 +38,7 @@ stdenv.mkDerivation rec {
     "-DLOCAL_CONFDIR=/etc/rspamd"
     "-DENABLE_JEMALLOC=ON"
   ] ++ lib.optional withFann "-DENABLE_FANN=ON"
+    ++ lib.optional withHyperscan "-DENABLE_HYPERSCAN=ON"
     ++ lib.optional withGd "-DENABLE_GD=ON";
 
   meta = with stdenv.lib; {
