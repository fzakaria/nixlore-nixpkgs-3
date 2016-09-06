From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: fix on darwin
Date: Tue, 06 Sep 2016 05:04:31 +0000
Message-ID: <17973.c244850612@nixpkgs.nixlore.dev>
In-Reply-To: <17973@nixpkgs.nixlore.dev>
References: <17973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17973#issuecomment-244850612
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works, but doesn't actually enable Cocoa OpenGL backend. Instead only X11 OpenGL is used. I've tried doing

```
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index e3803a5..bb2f27e 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -3,9 +3,9 @@
 , lua, lua5_sockets
 , libuchardet, libiconv ? null, darwin
 , rubberbandSupport ? !stdenv.isDarwin, rubberband ? null
-, x11Support ? true, libX11 ? null, libXext ? null, mesa ? null, libXxf86vm ? null
-, xineramaSupport ? true, libXinerama ? null
-, xvSupport ? true, libXv ? null
+, x11Support ? !stdenv.isDarwin, libX11 ? null, libXext ? null, mesa ? null, libXxf86vm ? null
+, xineramaSupport ? x11Support, libXinerama ? null
+, xvSupport ? x11Support, libXv ? null
 , sdl2Support? true, SDL2 ? null
 , alsaSupport ? !stdenv.isDarwin, alsaLib ? null
 , screenSaverSupport ? true, libXScrnSaver ? null
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
   ++ optional waylandSupport "--enable-wayland";

   configurePhase = ''
-    python ${waf} configure --prefix=$out $configureFlags
+    python ${waf} configure --prefix=$out $configureFlags -v
   '';

   nativeBuildInputs = [ docutils makeWrapper perl pkgconfig python which ];
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
   ] ++ optionals x11Support [ libX11 libXext mesa libXxf86vm ]
     ++ optional stdenv.isDarwin libiconv
     ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-       Cocoa CoreAudio ])
+       Cocoa CoreAudio OpenGL ])
     ++ optional alsaSupport alsaLib
     ++ optional xvSupport libXv
     ++ optional rubberbandSupport rubberband
```

I finally get stuck. The problem is that cocoa is not found due to https://github.com/NixOS/nixpkgs/issues/13778
