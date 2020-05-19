From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openconnect: patch CVE-2020-12105 & CVE-2020-12823
Date: Tue, 19 May 2020 21:52:56 +0000
Message-ID: <88208.patch.58f5c23823c4@nixpkgs.nixlore.dev>
In-Reply-To: <88208@nixpkgs.nixlore.dev>
References: <88208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88208/commits/58f5c23823c43c320b110c29c15690919705a228
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://nvd.nist.gov/vuln/detail/CVE-2020-12105
- https://nvd.nist.gov/vuln/detail/CVE-2020-12823
---
 pkgs/tools/networking/openconnect/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index a926ef1e1ddc..83e6f2d1230d 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib, fetchgit, darwin } :
+{ stdenv, fetchurl, fetchpatch, pkgconfig, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib, fetchgit, darwin } :
 
 assert (openssl != null) == (gnutls == null);
 
@@ -19,6 +19,19 @@ in stdenv.mkDerivation rec {
     sha256 = "14i9q727c2zc9xhzp1a9hz3gzb5lwgsslbhircm84dnbs192jp1k";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2020-12105.patch";
+      url = "https://gitlab.com/openconnect/openconnect/-/merge_requests/96.patch";
+      sha256 = "19ra55jql2f2sim9kkgybrm4abz28iax92iwpijiipz5lk2jz0ai";
+    })
+    (fetchpatch {
+      name = "CVE-2020-12823.patch";
+      url = "https://gitlab.com/openconnect/openconnect/-/merge_requests/108.patch";
+      sha256 = "1ycw0b7wbj6byb151vlyywr0y3x0prsyxal5gdds5xcsdr5s9va3";
+    })
+  ];
+
   outputs = [ "out" "dev" ];
   
   configureFlags = [
