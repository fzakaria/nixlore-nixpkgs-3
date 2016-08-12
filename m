From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [WIP] curl: remove entries in all-packages.nix for gnutls-variants
Date: Fri, 12 Aug 2016 12:38:00 +0000
Message-ID: <17694.patch.cfeca56995f3@nixpkgs.nixlore.dev>
In-Reply-To: <17694@nixpkgs.nixlore.dev>
References: <17694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17694/commits/cfeca56995f3a1ba750a15e223604efcbf916e40
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see: https://github.com/NixOS/nixpkgs/pull/17694#issuecomment-239445816
---
 pkgs/top-level/all-packages.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e4265ebeae3..7010c15db98e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1227,26 +1227,11 @@ in
     gssSupport = true;
   };
 
-  curlFullGnuTLS = lowPrio (self.curlFull.override {
-    sslSupport = false;
-    openssl = null;
-    gnutlsSupport = true;
-    gnutls = gnutls;
-  });
-
-  curlGnuTLS = lowPrio (self.curl.override {
-    sslSupport = false;
-    openssl = null;
-    gnutlsSupport = true;
-    gnutls = gnutls;
-  });
-
   curl = callPackage ../tools/networking/curl rec {
     fetchurl = fetchurlBoot;
     http2Support = !stdenv.isDarwin;
     zlibSupport = true;
     sslSupport = zlibSupport;
-    gnutls = null;
     scpSupport = zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin;
   };
 
