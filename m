From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] final one
Date: Thu, 19 Oct 2017 15:43:37 +0000
Message-ID: <30584.patch.842ce4055698@nixpkgs.nixlore.dev>
In-Reply-To: <30584@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584/commits/842ce4055698946c76ee5e340ac415d673b830d4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/msmtp/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 0a67bf1b5140..1a409fc885a2 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -1,6 +1,6 @@
 { stdenv, lib, fetchurl, autoreconfHook, pkgconfig
 , openssl, netcat-gnu, gnutls, gsasl, libidn, Security
-, libsecret ? null
+, withKeyring ? true, libsecret ? null
 , systemd ? null }:
 
 let
@@ -20,13 +20,14 @@ in stdenv.mkDerivation rec {
     ./paths.patch
   ];
 
-  buildInputs = [ openssl gnutls gsasl libidn libsecret ]
-    ++ stdenv.lib.optional stdenv.isDarwin Security;
+  buildInputs = [ openssl gnutls gsasl libidn ]
+    ++ stdenv.lib.optional stdenv.isDarwin Security
+    ++ stdenv.lib.optional withKeyring libsecret;
+
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
 
   configureFlags =
     stdenv.lib.optional stdenv.isDarwin [ "--with-macosx-keyring" ];
-    # ++ stdenv.lib.optional withKeyring [ "--with-libsecret" ];
 
   postInstall = ''
     substitute scripts/msmtpq/msmtpq $out/bin/msmtpq \
