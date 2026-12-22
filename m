From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] memcached: 1.6.45 -> 1.6.47 (#603691)
Date: Tue, 22 Dec 2026 01:06:25 +0000
Message-ID: <605789.patch.5db5ce86235b@nixpkgs.nixlore.dev>
In-Reply-To: <605789@nixpkgs.nixlore.dev>
References: <605789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605789/commits/5db5ce86235b27020db70a0344a159ee6e775290
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 04bc71ac141abac53a840cc40c545624da85dbff)
---
 pkgs/by-name/me/memcached/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
index 60dbfce191c3..d724a47ef786 100644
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
