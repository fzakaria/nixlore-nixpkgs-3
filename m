From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: add a version of curl which knows where to find ca-bundle.crt
Date: Sat, 29 Nov 2014 20:50:13 +0000
Message-ID: <5182.patch.cdcedeb705f3@nixpkgs.nixlore.dev>
In-Reply-To: <5182@nixpkgs.nixlore.dev>
References: <5182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5182/commits/cdcedeb705f33fb1f560ae0d736a63f9e7c602c6
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix        | 9 +++++++++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index e12db01ae726..2e872f5bb891 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -5,12 +5,15 @@
 , gssSupport ? false, gss ? null
 , c-aresSupport ? false, c-ares ? null
 , linkStatic ? false
+, cacertSupport ? false, cacert ? null
 }:
 
 assert zlibSupport -> zlib != null;
 assert sslSupport -> openssl != null;
 assert scpSupport -> libssh2 != null;
 assert c-aresSupport -> c-ares != null;
+assert cacertSupport -> cacert != null;
+
 
 stdenv.mkDerivation rec {
   name = "curl-7.38.0";
@@ -43,6 +46,7 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional c-aresSupport "--enable-ares=${c-ares}"
     ++ stdenv.lib.optional gssSupport "--with-gssapi=${gss}"
     ++ stdenv.lib.optionals linkStatic [ "--enable-static" "--disable-shared" ]
+    ++ stdenv.lib.optional cacertSupport [ "--with-ca-bundle=${cacert}/etc/ca-bundle.crt" ]
   ;
 
   dontDisableStatic = linkStatic;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d0284a6bad4..ee79f033f7e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -928,6 +928,15 @@ let
     scpSupport = zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin;
   };
 
+  curl_cacert = callPackage ../tools/networking/curl rec {
+    fetchurl = fetchurlBoot;
+    zlibSupport = true;
+    sslSupport = zlibSupport;
+    scpSupport = zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin;
+    cacertSupport = sslSupport;
+  };
+
+
   curl3 = callPackage ../tools/networking/curl/7.15.nix rec {
     zlibSupport = true;
     sslSupport = zlibSupport;
