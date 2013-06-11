From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Rename ruby gpgme gem to ruby-gpgme
Date: Tue, 11 Jun 2013 04:04:12 +0000
Message-ID: <610.patch.150a6a70637a@nixpkgs.nixlore.dev>
In-Reply-To: <610@nixpkgs.nixlore.dev>
References: <610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610/commits/150a6a70637a7ffc51222d80dc7bd699720eafda
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ruby_gpgme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ruby_gpgme/default.nix b/pkgs/development/libraries/ruby_gpgme/default.nix
index bbec073b5d26..c5f2366bfa1c 100644
--- a/pkgs/development/libraries/ruby_gpgme/default.nix
+++ b/pkgs/development/libraries/ruby_gpgme/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, gpgme, ruby, rubygems, hoe }:
 
-stdenv.mkDerivation rec {
-  name = "gpgme-1.0.8";
+stdenv.mkDerivation {
+  name = "ruby-gpgme-1.0.8";
 
   src = fetchurl {
     url = "https://github.com/ueno/ruby-gpgme/archive/1.0.8.tar.gz";
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     end
     EOF
 
-    cd "$out/${ruby.gemPath}/gems/${name}"
+    cd "$out/${ruby.gemPath}/gems/gpgme-1.0.8"
     mkdir src
     mv lib src
     sed -i "s/srcdir = ./srcdir = src/" Makefile
