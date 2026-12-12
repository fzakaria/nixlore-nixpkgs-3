From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] rtmpdump: fix for nettle_4
Date: Sat, 12 Dec 2026 15:19:54 +0000
Message-ID: <601400.patch.7f38461b47b0@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/7f38461b47b0149caf8020b3248030ebd6830d3c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151954.x1DhHnZRh1q5U8jmvOPSTBMEOZJBV7XrWKqjJZWPAbQ@z>

---
 pkgs/by-name/rt/rtmpdump/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index 12590109a1fd..abdc5ef86e02 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -2,12 +2,12 @@
   lib,
   stdenv,
   fetchgit,
+  fetchpatch,
   testers,
   versionCheckHook,
   zlib,
   gnutlsSupport ? false,
   gnutls,
-  nettle,
   opensslSupport ? true,
   openssl,
 }:
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rwMA9eougKnkpG+fe6vZIwOBt2CC1d9qI9a079EbE5o=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/rtmpdump/raw/4d382e199e486cd5b6bc0385cda916bda3b54753/f/rtmpdump-nettle4.patch";
+      hash = "sha256-hwo2Rjr9SlRqkgxplolIMetWKVrYj/7tkgYS5p/oQy4=";
+    })
+  ];
+
   postPatch = ''
     for file in rtmp{dump.1,gw.8}{,.html} librtmp/librtmp.3{,.html}; do
       substituteInPlace "$file" \
@@ -52,10 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     zlib
   ]
-  ++ lib.optionals gnutlsSupport [
-    gnutls
-    nettle
-  ]
+  ++ lib.optional gnutlsSupport gnutls
   ++ lib.optional opensslSupport openssl;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
