From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: disable HTTP/2 support
Date: Wed, 23 Nov 2016 01:10:37 +0000
Message-ID: <20639.patch.effd6e001479@nixpkgs.nixlore.dev>
In-Reply-To: <20639@nixpkgs.nixlore.dev>
References: <20639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20639/commits/effd6e001479e296c731e11b499ed0213b8e68c7
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most services like cache.nixos.org and nginx httpd servers are much slower
serving files using HTTP/2 with curl/nghttp2. The reason is unknown but
it's just annoying.
---
 pkgs/tools/networking/curl/default.nix | 2 +-
 pkgs/top-level/all-packages.nix        | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 56c0d26a999a..c4ed37a0f033 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, perl
-, http2Support ? true, nghttp2
+, http2Support ? false, nghttp2
 , idnSupport ? false, libidn ? null
 , ldapSupport ? false, openldap ? null
 , zlibSupport ? false, zlib ? null
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecb48fd70887..b0fbe0c4cf2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1327,7 +1327,6 @@ in
 
   curl = callPackage ../tools/networking/curl rec {
     fetchurl = fetchurlBoot;
-    http2Support = !stdenv.isDarwin;
     zlibSupport = true;
     sslSupport = zlibSupport;
     scpSupport = zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin;
