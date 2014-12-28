From: "Matthew William Cox" <sui@mattcox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: unbound 1.4.22 -> 1.5.1
Date: Sun, 28 Dec 2014 22:54:31 +0000
Message-ID: <5495.patch.676c462faab3@nixpkgs.nixlore.dev>
In-Reply-To: <5495@nixpkgs.nixlore.dev>
References: <5495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5495/commits/676c462faab3277ac7dcb1c3934011e25727fe04
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index 376717bbf7a8..e1a7a685b140 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -1,17 +1,22 @@
 { stdenv, fetchurl, openssl, expat, libevent }:
 
 stdenv.mkDerivation rec {
-  name = "unbound-1.4.22";
+  name = "unbound-${version}";
+  version = "1.5.1";
 
   src = fetchurl {
     url = "http://unbound.net/downloads/${name}.tar.gz";
-    sha256 = "17yjly9c00zfgbzvllqzjh668a4yk6vrinf47yrcs3hrna0m1bqw";
+    sha256 = "1v00k4b6m9wk0533s2jpg4rv9lhplh7zdp6vx2yyrmrbzc4jgy0g";
   };
- 
+
   buildInputs = [openssl expat libevent];
 
-  configureFlags = [ "--with-ssl=${openssl}" "--with-libexpat=${expat}"
-    "--localstatedir=/var" ];
+  configureFlags = [
+    "--with-ssl=${openssl}"
+    "--with-libexpat=${expat}"
+    "--with-libevent=${libevent}"
+    "--localstatedir=/var"
+  ];
 
   meta = {
     description = "Validating, recursive, and caching DNS resolver";
