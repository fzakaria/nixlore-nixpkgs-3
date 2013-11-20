From: "Rob Vermaas" <rob.vermaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] Add assertion for x86_64-linux for Fuze package.
Date: Wed, 20 Nov 2013 15:48:03 +0000
Message-ID: <1250.patch.c2ea1f50ba25@nixpkgs.nixlore.dev>
In-Reply-To: <1250@nixpkgs.nixlore.dev>
References: <1250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1250/commits/c2ea1f50ba2531b7326240bde13a62fd387afcb1
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/fuze/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/fuze/default.nix b/pkgs/applications/networking/instant-messengers/fuze/default.nix
index 61b440a26dc1..9ccada87fe2f 100644
--- a/pkgs/applications/networking/instant-messengers/fuze/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fuze/default.nix
@@ -2,6 +2,7 @@
 , libjpeg, curl, libX11, libXmu, libXv, libXtst, qt4, mesa, zlib
 , gnome, libidn, rtmpdump, c-ares, openldap, makeWrapper, cacert
 }:
+assert stdenv.system == "x86_64-linux";
 let
   curl_custom =
     stdenv.lib.overrideDerivation curl (args: { 
