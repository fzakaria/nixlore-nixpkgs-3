From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] botan: use github for src
Date: Mon, 26 Aug 2019 07:32:06 +0000
Message-ID: <67480.patch.0fc1d2a6e916@nixpkgs.nixlore.dev>
In-Reply-To: <67480@nixpkgs.nixlore.dev>
References: <67480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67480/commits/0fc1d2a6e9169823838decb025f7f7d95e244d10
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/2.0.nix     |  5 ++---
 pkgs/development/libraries/botan/default.nix |  5 ++---
 pkgs/development/libraries/botan/generic.nix | 21 +++++++++-----------
 3 files changed, 13 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/botan/2.0.nix b/pkgs/development/libraries/botan/2.0.nix
index 0c6e77cc3377..1bbb9b4cd3d3 100644
--- a/pkgs/development/libraries/botan/2.0.nix
+++ b/pkgs/development/libraries/botan/2.0.nix
@@ -1,9 +1,8 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  baseVersion = "2.11";
-  revision = "0";
-  sha256 = "0bwndamxfn34f7igkpmc8zs7xf52qwsjbykjm53583wxnff9cyra";
+  version = "2.11.0";
+  sha256 = "19pqpxbdrjyglbx9c0z8m98vj4bbidn66pkysjabyqx71596r2ah";
   postPatch = ''
     sed -e 's@lang_flags "@&--std=c++11 @' -i src/build-data/cc/{gcc,clang}.txt
   '';
diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 04652aa013aa..bab8301f2561 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -1,9 +1,8 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  baseVersion = "1.10";
-  revision = "17";
-  sha256 = "04rnha712dd3sdb2q7k2yw45sf405jyigk7yrjfr6bwd9fvgyiv8";
+  version = "1.10.17";
+  sha256 = "10807mx31vl1ql2bjq8j9mffx7yrh1rppy9k6nbhnc3b0z7nhwgm";
   extraConfigureFlags = "--with-gnump";
   postPatch = ''
     sed -e 's@lang_flags "@&--std=c++11 @' -i src/build-data/cc/{gcc,clang}.txt
diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
index 8eaaa259f79e..bc8d625ab1aa 100644
--- a/pkgs/development/libraries/botan/generic.nix
+++ b/pkgs/development/libraries/botan/generic.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, python, bzip2, zlib, gmp, openssl, boost
+{ stdenv, fetchFromGitHub, python, bzip2, zlib, gmp, openssl, boost
 # Passed by version specific builders
-, baseVersion, revision, sha256
+, version, sha256
 , extraConfigureFlags ? ""
 , postPatch ? null
 , darwin
@@ -9,17 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "botan";
-  version = "${baseVersion}.${revision}";
-
-  src = fetchurl {
-    name = "Botan-${version}.tgz";
-    urls = [
-       "http://files.randombit.net/botan/v${baseVersion}/Botan-${version}.tgz"
-       "http://botan.randombit.net/releases/Botan-${version}.tgz"
-       "https://github.com/randombit/botan/archive/${version}.tar.gz"
-    ];
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "randombit";
+    repo = "botan";
+    rev = version;
     inherit sha256;
   };
+
   inherit postPatch;
 
   buildInputs = [ python bzip2 zlib gmp openssl boost ]
@@ -49,5 +47,4 @@ stdenv.mkDerivation rec {
     platforms = ["x86_64-linux" "i686-linux" "x86_64-darwin"];
     license = licenses.bsd2;
   };
-  passthru.updateInfo.downloadPage = "http://files.randombit.net/botan/";
 }
