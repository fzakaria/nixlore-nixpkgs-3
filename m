From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pwsafe: inputs cleanup
Date: Thu, 25 Apr 2019 17:51:33 +0000
Message-ID: <60225.patch.d31e6a53922b@nixpkgs.nixlore.dev>
In-Reply-To: <60225@nixpkgs.nixlore.dev>
References: <60225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60225/commits/d31e6a53922be666dbbe936fac65ed8186832c13
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'qrencode' should be used instead of 'libqrencode' alias
---
 pkgs/applications/misc/pwsafe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pwsafe/default.nix b/pkgs/applications/misc/pwsafe/default.nix
index 1ae97ec37179..82b8f2cf8471 100644
--- a/pkgs/applications/misc/pwsafe/default.nix
+++ b/pkgs/applications/misc/pwsafe/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, cmake, pkgconfig, zip, gettext, perl
 , wxGTK31, libXext, libXi, libXt, libXtst, xercesc
-, libqrencode, libuuid, libyubikey, yubikey-personalization
+, qrencode, libuuid, libyubikey, yubikey-personalization
 , curl, openssl
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libXext libXi libXt libXtst wxGTK31
-    curl libqrencode libuuid openssl xercesc
+    curl qrencode libuuid openssl xercesc
     libyubikey yubikey-personalization
   ];
 
