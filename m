From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: Add chromecast support
Date: Tue, 26 Mar 2019 20:05:36 +0000
Message-ID: <58365.c476826289@nixpkgs.nixlore.dev>
In-Reply-To: <58365@nixpkgs.nixlore.dev>
References: <58365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58365#issuecomment-476826289
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're on the right track.  This should work:

```diff
diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index cd3999e38c0..f917a3c745b 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -13,6 +13,7 @@
 , jackSupport ? false
 , fetchpatch
 , removeReferencesTo
+, protobuf
 }:
 
 with stdenv.lib;
@@ -40,6 +41,7 @@ stdenv.mkDerivation rec {
     xorg.xlibsWrapper xorg.libXv xorg.libXvMC xorg.libXpm xorg.xcbutilkeysyms
     libdc1394 libraw1394 libopus libebml libmatroska libvdpau libsamplerate
     fluidsynth wayland wayland-protocols
+    protobuf
   ] ++ optional (!stdenv.hostPlatform.isAarch64) live555
     ++ optionals withQt5    [ qtbase qtsvg qtx11extras ]
     ++ optional jackSupport libjack2;
@@ -76,6 +78,8 @@ stdenv.mkDerivation rec {
   # "--enable-foo" flags here
   configureFlags = [
     "--with-kde-solid=$out/share/apps/solid/actions"
+    "--enable-sout"
+    "--enable-chromecast"
   ] ++ optional onlyLibVLC "--disable-vlc";
 
   # Remove runtime dependencies on libraries
```
