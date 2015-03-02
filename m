From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Fix gltron. Sinterklaas present for iElectric.
Date: Mon, 02 Mar 2015 08:17:07 +0000
Message-ID: <6626.patch.013705113bb9@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/013705113bb95f5e43b779c94c231f4f0f3b89fc
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gltron/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/gltron/default.nix b/pkgs/games/gltron/default.nix
index ebdd95f70735..77d122b36117 100644
--- a/pkgs/games/gltron/default.nix
+++ b/pkgs/games/gltron/default.nix
@@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
 
   patches = [ ./gentoo-prototypes.patch ];
 
+  postPatch = ''
+     # Fix http://sourceforge.net/p/gltron/bugs/15
+     sed -i /__USE_MISC/d lua/src/lib/liolib.c
+  '';
+
   # The build fails, unless we disable the default -Wall -Werror
   configureFlags = "--disable-warn";
 
@@ -20,6 +25,5 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl2Plus;
     maintainers = with stdenv.lib.maintainers; [viric];
     platforms = with stdenv.lib.platforms; linux;
-    broken = true; # see http://sourceforge.net/p/gltron/bugs/15
   };
 }
