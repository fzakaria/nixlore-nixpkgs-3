From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] kbd: Make vlock optional
Date: Mon, 04 Nov 2019 22:30:54 +0000
Message-ID: <72802.patch.6d5be2e74189@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/6d5be2e74189a6d9d4770e4bca429cdd06db2a8d
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with vlock is that it pulls in PAM, and PAM is quite large,
while kbd is a pretty basic package that might be very useful for basic
console-related activities, such as setting font during early boot.
---
 pkgs/os-specific/linux/kbd/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
index 3386a7f92062..0d95eaacaabd 100644
--- a/pkgs/os-specific/linux/kbd/default.nix
+++ b/pkgs/os-specific/linux/kbd/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl, autoreconfHook,
   gzip, bzip2, pkgconfig, flex, check,
-  pam, coreutils
+  pam, coreutils,
+
+  withVlock ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +18,8 @@ stdenv.mkDerivation rec {
     "--enable-optional-progs"
     "--enable-libkeymap"
     "--disable-nls"
+  ] ++ stdenv.lib.optional (!withVlock) [
+    "--disable-vlock"
   ];
 
   patches = [ ./search-paths.patch ];
@@ -58,7 +62,7 @@ stdenv.mkDerivation rec {
   '';
 
 
-  buildInputs = [ check pam ];
+  buildInputs = [ check ] ++ stdenv.lib.optional withVlock pam;
   nativeBuildInputs = [ autoreconfHook pkgconfig flex ];
 
   makeFlags = [ "setowner=" ];
