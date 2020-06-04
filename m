From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-transcoding: init at 0.25.2
Date: Thu, 04 Jun 2020 20:55:16 +0000
Message-ID: <69102.c639111325@nixpkgs.nixlore.dev>
In-Reply-To: <69102@nixpkgs.nixlore.dev>
References: <69102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69102#issuecomment-639111325
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that should definitely be possible. Unfortunately, when I tried disabling the numactl dependency on macOS with

```diff
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -10,7 +10,7 @@
 { stdenv, lib, fetchFromGitHub,
   # Main build tools
   pkgconfig, autoconf, automake, libtool, m4, lzma, python3,
-  numactl,
+  numactl ? null,
   # Processing, video codecs, containers
   ffmpeg-full, nv-codec-headers, libogg, x264, x265, libvpx, libtheora, dav1d,
   # Codecs, audio
@@ -48,6 +48,7 @@ assert stdenv.isDarwin -> AudioToolbox != null
        && Foundation != null
        && libobjc != null
        && VideoToolbox != null;
+assert !stdenv.isDarwin -> numactl != null;
 
 stdenv.mkDerivation rec {
   pname = "handbrake";
@@ -94,8 +95,9 @@ _EOF
     ffmpeg-full libogg libtheora x264 x265 libvpx dav1d
     libopus lame libvorbis a52dec speex libsamplerate
     libiconv fribidi fontconfig freetype libass jansson libxml2 harfbuzz
-    libdvdread libdvdnav libdvdcss libbluray lzma numactl
-  ] ++ lib.optionals useGtk [
+    libdvdread libdvdnav libdvdcss libbluray lzma
+  ] ++ lib.optional (!stdenv.isDarwin) numactl
+  ++ lib.optionals useGtk [
     glib gtk3 libappindicator-gtk3 libnotify
     gst_all_1.gstreamer gst_all_1.gst-plugins-base dbus-glib udev
     libgudev hicolor-icon-theme
```

the build only reached the configure step:

```
find: xcodebuild...(fail) not found
  : name[0] = xcodebuild
ERROR: unable to continue; configure stop.
```

I don’t think Handbrake has always required Xcode to build. If it really does now—even if we only want to build the CLI version—then we may be able to use the same hack as the MacVim derivation, which basically just symlinks some parts of the Xcode toolchain so that they’re available during the Nix build. This is impure but I don’t know of any other way to invoke Xcode from Nix 😕
