From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] msmtp: compiles with keyring support by default
Date: Thu, 19 Oct 2017 15:43:35 +0000
Message-ID: <30584.patch.be6217fc0e4f@nixpkgs.nixlore.dev>
In-Reply-To: <30584@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584/commits/be6217fc0e4fdc3b8356095bf2f61378139ab593
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is recommended by msmtp http://msmtp.sourceforge.net/doc/msmtp.html#Authentication.
---
 pkgs/applications/networking/msmtp/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 85e5abdc9b6e..f72a7492d2f0 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -1,5 +1,6 @@
 { stdenv, lib, fetchurl, autoreconfHook, pkgconfig
 , openssl, netcat-gnu, gnutls, gsasl, libidn, Security
+, libsecret, withKeyring ? true
 , systemd ? null }:
 
 let
@@ -20,11 +21,13 @@ in stdenv.mkDerivation rec {
   ];
 
   buildInputs = [ openssl gnutls gsasl libidn ]
-    ++ stdenv.lib.optional stdenv.isDarwin Security;
+    ++ stdenv.lib.optional stdenv.isDarwin Security
+    ++ stdenv.lib.optional withKeyring libsecret;
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
   configureFlags =
-    stdenv.lib.optional stdenv.isDarwin [ "--with-macosx-keyring" ];
+    stdenv.lib.optional stdenv.isDarwin [ "--with-macosx-keyring" ]
+    ++ stdenv.lib.optional withKeyring [ "--with-libsecret" ];
 
   postInstall = ''
     substitute scripts/msmtpq/msmtpq $out/bin/msmtpq \
