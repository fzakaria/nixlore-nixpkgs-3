From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] phpPackages: fix error search /usr/bin/file
Date: Thu, 05 Dec 2019 07:19:51 +0000
Message-ID: <75033.patch.bb798c07e16d@nixpkgs.nixlore.dev>
In-Reply-To: <75033@nixpkgs.nixlore.dev>
References: <75033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75033/commits/bb798c07e16d279c3590f864127509a5ef4201fb
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-pecl.nix | 6 +++++-
 pkgs/top-level/php-packages.nix   | 2 +-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
index a1030e3b34fa..9694e9ed36a2 100644
--- a/pkgs/build-support/build-pecl.nix
+++ b/pkgs/build-support/build-pecl.nix
@@ -1,4 +1,4 @@
-{ stdenv, php, autoreconfHook, fetchurl, re2c }:
+{ stdenv, php, autoreconfHook, fetchurl, file, re2c }:
 
 { pname
 , version
@@ -23,4 +23,8 @@ stdenv.mkDerivation (args // {
   makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
 
   autoreconfPhase = "phpize";
+
+  preConfigure = ''
+    substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file
+  '';
 })
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index eb0ddf2dc29f..5a3898c20cc9 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -4,7 +4,7 @@ let
   self = with self; {
     buildPecl = import ../build-support/build-pecl.nix {
       inherit php;
-      inherit (pkgs) stdenv autoreconfHook fetchurl re2c;
+      inherit (pkgs) stdenv autoreconfHook fetchurl file re2c;
     };
 
     # Wrap mkDerivation to prepend pname with "php-" to make names consistent
