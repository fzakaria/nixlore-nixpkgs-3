From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] HACK: curl: Enable cross-compilation
Date: Sat, 28 Oct 2017 00:07:04 +0000
Message-ID: <30882.patch.e01541bb66dd@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/e01541bb66ddf463082f28fd42bffe402b949254
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index dbe2a6639352..b4d0e86c4859 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, perl
+{ stdenv, lib, fetchurl, pkgconfig, perl
 , http2Support ? true, nghttp2
 , idnSupport ? false, libidn ? null
 , ldapSupport ? false, openldap ? null
@@ -93,6 +93,16 @@ stdenv.mkDerivation rec {
         ( if gnutlsSupport then "--with-gnutls=${gnutls.crossDrv}" else "--without-gnutls" )
         "--with-random /dev/urandom"
       ];
+
+    # Hack: when cross-compiling we need to manually add rpaths to ensure that
+    # the linker can find find zlib and openssl when linking the libcurl shared
+    # object.
+    NIX_LDFLAGS = ''
+      -rpath-link ${lib.getLib openssl}/lib
+      -rpath-link ${lib.getLib libssh2}/lib
+      -rpath-link ${lib.getLib nghttp2}/lib
+    '';
+    makeFlags = "V=1";
   };
 
   passthru = {
