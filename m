From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] apt-dater: use autoreconfHook
Date: Wed, 29 Nov 2017 16:15:25 +0000
Message-ID: <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
In-Reply-To: <32175@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175/commits/caa76194854ed94ce07e89772c83f5d1fd85a426
X-GitHub-Login: enko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/apt-dater/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
index 34964aed055a..988147d7ab00 100644
--- a/pkgs/tools/package-management/apt-dater/default.nix
+++ b/pkgs/tools/package-management/apt-dater/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub
-, automake, autoconf, pkgconfig, gettext
+, autoreconfHook, pkgconfig, gettext
 , vim, glib, libxml2, openssl, ncurses, popt, screen
 }:
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    pkgconfig automake autoconf gettext
+    pkgconfig autoreconfHook gettext
   ];
 
   buildInputs = [
