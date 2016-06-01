From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] seafile: 5.1.2 -> 5.1.4
Date: Wed, 01 Jun 2016 15:07:00 +0000
Message-ID: <15900.patch.4299e9273730@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/4299e92737309b26010051538b3b7c4d785f717a
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests show that 5.1.2 has an error in seaf-cli which is fixed in the
latest 5.1.x version.
---
 pkgs/servers/seafile/default.nix        | 4 ++--
 pkgs/servers/seafile/seahub.nix         | 4 ++--
 pkgs/tools/networking/ccnet/default.nix | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/seafile/default.nix b/pkgs/servers/seafile/default.nix
index bf5608aa67bf..a01f9e5c814e 100644
--- a/pkgs/servers/seafile/default.nix
+++ b/pkgs/servers/seafile/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec
 {
-  version = "5.1.2";
+  version = "5.1.4";
   name = "seafile-${version}";
 
   src = fetchurl {
     url = "https://github.com/haiwen/seafile/archive/v${version}-server.tar.gz";
-    sha256 = "0kj6af695b9mrdfnvgw5zkkslncrqs035q3pna08anpa203vw4xq";
+    sha256 = "06b97qb56qsnw93fjrdaglmfll2mvf0s8jh96i53smjjqa5jsnxl";
   };
 
   buildInputs = [ which automake autoconf pkgconfig libtool libarchive libevhtp-seafile vala python intltool fuse ccnet curl acl attr lzma bzip2 makeWrapper];
diff --git a/pkgs/servers/seafile/seahub.nix b/pkgs/servers/seafile/seahub.nix
index 437dfdc7eaec..46f3b843787f 100644
--- a/pkgs/servers/seafile/seahub.nix
+++ b/pkgs/servers/seafile/seahub.nix
@@ -1,12 +1,12 @@
 {stdenv, fetchurl, python, pythonPackages, makeWrapper, seafile}:
 
 stdenv.mkDerivation rec {
-  version = "5.1.2";
+  version = "5.1.4";
   name = "seafile-seahub-${version}";
 
   src = fetchurl {
     url = "https://github.com/haiwen/seahub/archive/v${version}-server.tar.gz";
-    sha256 = "1k3y803p8fpnxqv6a90akcfb3b1brgli85p4pkvl87299k8gid83";
+    sha256 = "1cd6425abi8h8xdsjch7mkdpkfi3k5pyl2p1qrnkq4ivfqs7hay6";
   };
 
   dontBuild = true;
diff --git a/pkgs/tools/networking/ccnet/default.nix b/pkgs/tools/networking/ccnet/default.nix
index a043eb5b6fdb..df76ba7f00de 100644
--- a/pkgs/tools/networking/ccnet/default.nix
+++ b/pkgs/tools/networking/ccnet/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec
 {
-  version = "5.1.2";
+  version = "5.1.4";
   name = "ccnet-${version}";
 
   src = fetchurl
   {
     url = "https://github.com/haiwen/ccnet/archive/v${version}-server.tar.gz";
-    sha256 = "1b8azfdxg1dvv3x8cl0skbm1g1kz89zm0dlja4xd1b135q094bbj";
+    sha256 = "0k1wn58kxx1llb4siavas3krmz0lm1a25wk0hh5c173isj03lac9";
   };
 
   buildInputs = [ which automake autoconf pkgconfig libtool vala python ];
