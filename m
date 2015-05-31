From: "Bart Brouns" <bart@magnetopon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaaa: refactor needed by libclthreads refactor
Date: Sun, 31 May 2015 11:53:33 +0000
Message-ID: <8086.patch.77fc22e67995@nixpkgs.nixlore.dev>
In-Reply-To: <8086@nixpkgs.nixlore.dev>
References: <8086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8086/commits/77fc22e6799585260427400f00aa20ef2a13d91d
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jaaa/default.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/applications/audio/jaaa/default.nix b/pkgs/applications/audio/jaaa/default.nix
index 0f29ce34cacf..0b8f8863d6c7 100644
--- a/pkgs/applications/audio/jaaa/default.nix
+++ b/pkgs/applications/audio/jaaa/default.nix
@@ -13,18 +13,6 @@ stdenv.mkDerivation rec {
     alsaLib libclthreads libclxclient libX11 libXft libXrender fftwFloat jack2 zita-alsa-pcmi
   ];
 
-  NIX_CFLAGS_COMPILE = [
-    "-I${xlibs.xproto}/include"
-    "-I${libX11}/include"
-    "-I${libXft}/include"
-    "-I${freetype}/include"
-    "-I${fontconfig}/include"
-    "-I${libXrender}/include"
-    "-I${xlibs.renderproto}/include"
-    "-I${alsaLib}/include"
-    "-I${zita-alsa-pcmi}/include"
-  ];
-
   makeFlags = [
     "PREFIX=$(out)"
     "SUFFIX=''"
@@ -38,7 +26,7 @@ stdenv.mkDerivation rec {
     homepage = http://kokkinizita.linuxaudio.org/linuxaudio/index.html;
     description = "JACK and ALSA Audio Analyser";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ magnetophon ];
+    maintainers = [ maintainers.magnetophon ];
     platforms = platforms.linux;
   };
 }
