From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix drm and vulkan support
Date: Tue, 06 Aug 2019 10:49:46 +0000
Message-ID: <64442.c518618432@nixpkgs.nixlore.dev>
In-Reply-To: <64442@nixpkgs.nixlore.dev>
References: <64442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64442#issuecomment-518618432
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Noticed my Vulkan settings in my mpv config weren't doing anything

@tadeokondrak I'd also be interested how you've noticed this.

**Also**: According to the [changelog](https://github.com/mpv-player/mpv/blob/9b8d3eff78e4bf74486ebf6bc5c3706db423970a/RELEASE_NOTES
) the switch to `libplacebo` is not part of the current release (0.29.1, 0.30.0 is not yet released). So from a quick look it seems to early for the change to mpv.

But I would like to merge the addition of `libplacebo` as I could use that for another package (`dav1d`) as well (that's how I just noticed this PR).

Even without this PR Vulkan support seems fine according to the log (I haven't had a closer look though):
```bash
mpv -v --gpu-api=vulkan "$video" | grep vulkan
[cplayer] Command line options: '-v' '--gpu-api=vulkan' "$video"
[cplayer] List of enabled features: 52 alsa asm atomics caca cplayer cplugins cuda-hwaccel debug-build drm drmprime dvbin dvdnav dvdread dvdread-common egl-helpers egl-x11 fchmod ffmpeg ffnvcodec gbm.h gl gl-wayland gl-x11 glibc-thread-name glob glob-posix gnuc gpl iconv javascript jpeg lcms2 libaf libass libass-osd libav-any libavcodec libavdevice libbluray libdl libm libmpv-shared librt linux-fstatfs lua optimize oss-audio plain-gl posix posix-or-mingw posix-spawn posix-spawn-native pthreads pulse rubberband shaderc shaderc-shared stdatomic uchardet vaapi vaapi-egl vaapi-glx vaapi-wayland vaapi-x-egl vaapi-x11 vdpau vdpau-gl-x11 vt.h vulkan wayland wayland-protocols x11 xv zlib zsh-comp
[vo/gpu/vulkan] Initializing GPU context 'waylandvk'
[vo/gpu/vulkan] Creating instance with extensions:
[vo/gpu/vulkan]     VK_KHR_surface
[vo/gpu/vulkan]     VK_KHR_wayland_surface
[vo/gpu/vulkan] Initializing GPU context 'x11vk'
[vo/gpu/vulkan] Creating instance with extensions:
[vo/gpu/vulkan]     VK_KHR_surface
[vo/gpu/vulkan]     VK_KHR_xlib_surface
[vo/gpu/vulkan] Probing for vulkan devices:
[vo/gpu/vulkan]     GPU 0: Intel(R) Iris Plus Graphics 640 (Kaby Lake GT3e) (integrated)
[vo/gpu/vulkan]     GPU 1: Intel(R) Iris Plus Graphics 640 (Kaby Lake GT3e) (integrated)
[vo/gpu/vulkan] Chose device:
[vo/gpu/vulkan]     Device Name: Intel(R) Iris Plus Graphics 640 (Kaby Lake GT3e)
[...]
[vo/gpu/vulkan] Initializing SPIR-V compiler 'shaderc'
[vo/gpu/vulkan] Queue families supported by device:
[vo/gpu/vulkan]     QF 0: flags 0x7 num 1
[vo/gpu/vulkan] Using graphics queue (QF 0)
[vo/gpu/vulkan] Creating vulkan device with extensions:
[vo/gpu/vulkan]     VK_KHR_swapchain
```
