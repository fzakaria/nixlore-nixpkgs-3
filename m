From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam In-home-streaming has broken hardware decoding
Date: Thu, 09 May 2019 18:29:59 +0000
Message-ID: <52496.c491015816@nixpkgs.nixlore.dev>
In-Reply-To: <52496@nixpkgs.nixlore.dev>
References: <52496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52496#issuecomment-491015816
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clefru I'm trying to get hardware decoding in steam streaming working, so I applied this patch to runtime-wrapped.nix as you suggected:

```patch
--- a/pkgs/games/steam/runtime-wrapped.nix
+++ b/pkgs/games/steam/runtime-wrapped.nix
@@ -8,7 +8,8 @@ let
     libpulseaudio
     alsaLib
     openalSoft
-    libva1
+    libva
+    ffmpeg
     libvdpau
     vulkan-loader
     gcc.cc.lib
```

Then I run `nix-build -A steam && ./result/bin/steam`, remove steam libraries `rm ~/.local/share/Steam/ubuntu12_32/libav*`, but I'm still getting this error in stdout:

```
ffmpeg verbose: Opened VA display via X11 display :0.
ffmpeg verbose: libva: VA-API version 1.4.0
ffmpeg verbose: libva: va_getDriverName() returns 0
ffmpeg verbose: libva: Trying to open /run/opengl-driver-32/lib/dri/i965_drv_video.so
ffmpeg verbose: libva: Trying to open /usr/lib/dri/i965_drv_video.so
ffmpeg verbose: libva: Trying to open /usr/lib32/dri/i965_drv_video.so
ffmpeg verbose: libva: va_openDriver() returns -1
ffmpeg error: Failed to initialise VAAPI connection: -1 (unknown libva error).
CVAAPIAccel: av_hwdevice_ctx_create() failed
libavcodec software decoding with 4 threads
```

Am I missing something?
