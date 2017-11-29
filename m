From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] apt-dater: use global automake
Date: Wed, 29 Nov 2017 16:15:24 +0000
Message-ID: <32175.patch.691a65c1deb0@nixpkgs.nixlore.dev>
In-Reply-To: <32175@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175/commits/691a65c1deb085a62f255ac474647bc32e9f4f51
X-GitHub-Login: enko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and not automake115x which is not a valid attribute anymore
---
 pkgs/tools/package-management/apt-dater/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
index dcd0a515c9b9..34964aed055a 100644
--- a/pkgs/tools/package-management/apt-dater/default.nix
+++ b/pkgs/tools/package-management/apt-dater/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub
-, automake115x, autoconf, pkgconfig, gettext
+, automake, autoconf, pkgconfig, gettext
 , vim, glib, libxml2, openssl, ncurses, popt, screen
 }:
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    pkgconfig automake115x autoconf gettext
+    pkgconfig automake autoconf gettext
   ];
 
   buildInputs = [
