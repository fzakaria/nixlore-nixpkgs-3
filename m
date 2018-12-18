From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam In-home-streaming has broken hardware decoding
Date: Tue, 18 Dec 2018 18:50:59 +0000
Message-ID: <52496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52496
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Steam ships with ffmpeg libraries (in `.local/share/Steam/ubuntu12_32/libav*`) that depend on `libva.so.1`. `libva.so.1` does not work on NixOS in its current form because when combined with `/run/opengl-driver-32/lib/dri`, the following happens:

```
ffmpeg verbose: Opened VA display via X11 display :0.
ffmpeg error: Failed to initialise VAAPI connectilibva info: VA-API version 0.39.4
libva info: va_getDriverName() returns 0
libva info: Trying to open /run/opengl-driver-32/lib/dri/radeonsi_drv_video.so
libva error: /run/opengl-driver-32/lib/dri/radeonsi_drv_video.so has no function __vaDriverInit_0_32
libva info: Trying to open /usr/lib/dri/radeonsi_drv_video.so
libva info: Trying to open /usr/lib32/dri/radeonsi_drv_video.so
libva info: va_openDriver() returns -1
libva info: VA-API version 0.39.4
```

`libva.so.1` tries to find the `__vaDriverInit_0_32` symbol in the driver.so and fails, as the mesa compilation that produced `radeonsi_drv_video.so` was compiled when libva with MAJOR=1 and MINOR=1 was in scope, resulting in a `__vaDriverInit_1_1` instead of the needed `__vaDriverInit_0_32`. The reason for this is `libva-minimal` being a [build input](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/mesa/default.nix#L152) to Mesa compilation instead of libva1-minimal. The logic for this madness is found [within Mesa](https://cgit.freedesktop.org/mesa/mesa/tree/src/gallium/state_trackers/va/Makefile.am#n32) and the `VA_DRIVER_INIT_FUNC` definition that steals the function name from the VA lib used for compilation.

### Steps to reproduce
Run steam and use in-home streaming. Turn on the in-home streaming diagnostics in the client steam settings and see that in the diagnostic you see the decoder library be "libavcodec software decoding". Also in the console of the steam invocation you will see the snippet above when starting to stream.

## Suggested fixes:
Instead pushing libva1 into the steam runtime, we should push an updated version of libav*.so in there that links against libva.so.2 not libva.so.1. In the overridePackages of runtime-wrapped.nix, including ffmpeg+libva instead of libva1 kind of works, when after starting Steam, you delete `$HOME/.local/share/Steam/ubuntu12_32/libav*`. Then starting streaming, and the streaming client picks up the updated libav*.so. However, on the next Steam restart, Steam detects missing files and reinstalls them. I have yet to find a way to make this permanent. And I have no idea how this affects other programs run in the context of the steam runtime.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52496
