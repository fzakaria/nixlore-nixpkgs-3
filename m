From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] linux/make-bootstrap-tools: Add support for ssl to curl
Date: Sun, 31 May 2015 02:30:27 +0000
Message-ID: <8081.patch.d320ecd5f8e0@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081/commits/d320ecd5f8e0a1277da63677c8c1914758553129
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will open up options for sourcing tarballs from repositories like
github as they only serve tarballs over ssl. It will also allow us to
eventually verify all tls connections made by fetchurl.
---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 3 +++
 pkgs/tools/networking/curl/default.nix     | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index fd57082fda01..ef1b748e115f 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -80,6 +80,9 @@ rec {
         cp ${patchelf}/bin/* $out/bin
         cp ${curl-light}/bin/curl $out/bin
 
+        # Add ca certificates for curl
+        mkdir -p $out/etc/ssl/certs
+        cp -d ${cacert}/ca-bundle.crt $out/etc/ssl/certs
 
         # Copy what we need of GCC.
         cp -d ${gcc.cc}/bin/gcc $out/bin
diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 8a101e9845a6..3c246571c930 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -17,7 +17,7 @@ let
 
   # Normal Depedencies
   optZlib = if isLight then null else shouldUsePkg zlib;
-  optOpenssl = if isLight then null else shouldUsePkg openssl;
+  optOpenssl = shouldUsePkg openssl;
   optLibssh2 = if isLight then null else shouldUsePkg libssh2;
   optLibnghttp2 = if isLight then null else shouldUsePkg libnghttp2;
   optC-ares = if isLight then null else shouldUsePkg c-ares;
