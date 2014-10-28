From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssl: optional static builds
Date: Tue, 28 Oct 2014 14:19:21 +0000
Message-ID: <4699.patch.11b15f5cafcf@nixpkgs.nixlore.dev>
In-Reply-To: <4699@nixpkgs.nixlore.dev>
References: <4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4699/commits/11b15f5cafcf846719128cd1892f36c3ca53e26a
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 2ea94ef50453..e636c4d3b8ad 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchurl, perl
-, withCryptodev ? false, cryptodevHeaders }:
+, withCryptodev ? false, cryptodevHeaders, static ? false }:
+
+with stdenv.lib;
 
 let
   name = "openssl-1.0.1j";
@@ -72,7 +74,7 @@ stdenv.mkDerivation {
   # Parallel building is broken in OpenSSL.
   enableParallelBuilding = false;
 
-  postInstall =
+  postInstall = optionalString (!static)
     ''
       # If we're building dynamic libraries, then don't install static
       # libraries.
