From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "fix phpPackages memcache,memcached,xdebug"
Date: Mon, 04 Dec 2017 09:20:15 +0000
Message-ID: <32302.patch.7d7d3775e5cf@nixpkgs.nixlore.dev>
In-Reply-To: <32302@nixpkgs.nixlore.dev>
References: <32302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32302/commits/7d7d3775e5cf5d3e1ffccaf1f786368850632cb8
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8c125c0c7448086cb4bd8dafd1f798d8697fcd78.
---
 pkgs/build-support/build-pecl.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
index ce948739c320..738dbb56708d 100644
--- a/pkgs/build-support/build-pecl.nix
+++ b/pkgs/build-support/build-pecl.nix
@@ -22,6 +22,4 @@ stdenv.mkDerivation (args // {
   makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
 
   autoreconfPhase = "phpize";
-
-  preConfigure = "touch unix.h";
 })
