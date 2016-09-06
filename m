From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vp: fix build
Date: Tue, 06 Sep 2016 09:25:32 +0000
Message-ID: <18353.patch.04fc49a2e199@nixpkgs.nixlore.dev>
In-Reply-To: <18353@nixpkgs.nixlore.dev>
References: <18353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18353/commits/04fc49a2e1995ae2a10b2f76d55b8acc7cc5eff5
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vp/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/vp/default.nix b/pkgs/applications/misc/vp/default.nix
index c40df820b33d..126298fb9e8b 100644
--- a/pkgs/applications/misc/vp/default.nix
+++ b/pkgs/applications/misc/vp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoconf, automake, SDL, SDL_image }:
+{ stdenv, fetchFromGitHub, autoreconfHook, SDL, SDL_image }:
 
 stdenv.mkDerivation rec {
   name = "vp-${version}";
@@ -11,11 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "08q6xrxsyj6vj0sz59nix9isqz84gw3x9hym63lz6v8fpacvykdq";
   };
 
-  buildInputs = [ SDL autoconf automake SDL_image ];
+  configureFlags = [ "CFLAGS=-I${SDL_image}/include/SDL" ];
 
-  preConfigure = ''
-    autoreconf -i
-  '';
+  buildInputs = [ SDL autoreconfHook SDL_image ];
 
   meta = with stdenv.lib; {
     homepage = http://brlcad.org/~erik/;
