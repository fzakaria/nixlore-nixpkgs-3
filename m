From: "Emil Rangden" <emil.rangden@chas.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fix phpPackages memcache,memcached,xdebug
Date: Thu, 05 Feb 2015 19:37:00 +0000
Message-ID: <6182.patch.8c125c0c7448@nixpkgs.nixlore.dev>
In-Reply-To: <6182@nixpkgs.nixlore.dev>
References: <6182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6182/commits/8c125c0c7448086cb4bd8dafd1f798d8697fcd78
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages, and maybe some more include unix.h for some reason.
Creating that file makes them build, and in the case of xdebug also
appear to work.
---
 pkgs/build-support/build-pecl.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
index 135b68186f3a..5837d413abc9 100644
--- a/pkgs/build-support/build-pecl.nix
+++ b/pkgs/build-support/build-pecl.nix
@@ -20,4 +20,6 @@ stdenv.mkDerivation (args // {
   makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
 
   autoreconfPhase = "phpize";
+
+  preConfigure = "touch unix.h";
 })
