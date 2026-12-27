From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] memcached: 1.6.45 -> 1.6.47 (#603691)
Date: Sun, 27 Dec 2026 00:45:01 +0000
Message-ID: <607833.patch.04bc71ac141a@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/04bc71ac141abac53a840cc40c545624da85dbff
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/me/memcached/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
index f9350f9874d3..a9d895dc01cc 100644
--- a/pkgs/by-name/me/memcached/package.nix
+++ b/pkgs/by-name/me/memcached/package.nix
@@ -2,24 +2,27 @@
   lib,
   stdenv,
   fetchurl,
+  pkg-config,
   cyrus_sasl,
   libevent,
   nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.6.45";
+  version = "1.6.47";
   pname = "memcached";
 
   src = fetchurl {
     url = "https://memcached.org/files/memcached-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-02LGTm2NUocVNQHqv3yFtKdhQy+/U/XXsIXQuxZTwd0=";
+    sha256 = "sha256-Go7PQjtSgUf4+3oe82Io4J5wXKWPj4qi78CefUO1sT4=";
   };
 
   configureFlags = [
     "ac_cv_c_endian=${if stdenv.hostPlatform.isBigEndian then "big" else "little"}"
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
     cyrus_sasl
     libevent
