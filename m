From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv cannot find libcuda.so.1
Date: Fri, 30 Aug 2019 17:09:21 +0000
Message-ID: <67780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67780
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In mpv, CUDA-accelerated playback worked a few months ago after #54392 landed, but now no longer does.

**To Reproduce**
Steps to reproduce the behavior:
1. Run NixOS master with an NVIDIA card and `services.xserver.videoDrivers = [ "nvidia" ];`
2.
```
strace -f /run/current-system/sw/bin/mpv --hwdec=nvdec --msg-level=vd=debug some-file.mkv
```
and observe:
```
[pid  5496] write(1, "\33[0;32m[vd] Looking at hwdec hev"..., 43[vd] Looking at hwdec hevc-nvdec...
) = 43                                                                                                                                                                                                                                                                                                                                                    
[pid  5496] write(1, "\33[0m", 4)       = 4
[pid  5496] write(15, "\0", 1 <unfinished ...>
[pid  5594] <... poll resumed>)         = 1 ([{fd=14, revents=POLLIN}])
[pid  5496] <... write resumed>)        = 1
[pid  5594] read(14,  <unfinished ...>
[pid  5496] futex(0x188e0f0, FUTEX_WAIT_PRIVATE, 0, NULL <unfinished ...>
[pid  5594] <... read resumed>"\0", 100) = 1
[pid  5594] getpid()                    = 5496
[pid  5594] getpid()                    = 5496
[pid  5594] openat(AT_FDCWD, "/nix/store/2c4irxk3xishxsfk145bcznxlz7bcxhx-libX11-1.6.7/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/b0kyw4faqxldm7p3zr3sqyy6mvvqhx0i-libXext-1.3.4/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/ivcaj9i88v4id9srr1i5513kqvfw801r-libXScrnSaver-1.2.3/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/54lgm2i0jk1zsglbcx1v7n5fmpxzxl0w-libXinerama-1.1.4/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/1va7jvvmz7wv42ci8xs23h4df9dkr2p3-libXrandr-1.5.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/58fnv7b4zqsw3cpgzgcv3kyz8sg3l2kq-libvdpau-1.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/09m1aqi2i3rnxcnj80c2ixzay94xlhas-libglvnd-1.0.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/a564sxn9slyvr4wrqjhhqa1r52s1wg6g-wayland-1.17.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/brsf978m7ig68lgqv7hgb4ig18y6hyxv-libpulseaudio-12.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/d660im7izf0snzbyzxg55xhagdq137gl-libcaca-0.99.beta19/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/xlqcphqh1z8xhzwy1h65ag4y2x4ivpg9-ffmpeg-4.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/dyjcgkzf26g1nxy5j6dgx58bgc2kbawl-libva-2.5.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/nlvvnipjqwngx14zfgyvk4kpcil1lad5-libdvdread-6.0.1/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/85fwvlq73xqqbd2r70vamgigyplaqpzq-libdvdnav-6.0.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/62qwg1zyn1mdz2j784gw87xw4vgspcva-libdrm-2.4.99/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/6z4xviqgh6gwav1c24qxld4vnbmgl2lk-rubberband-1.8.1/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/7m00n8k7dd8l4ynzlwq5cc48lbqvjal1-libass-0.14.0/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/c32li3nyb28yq2krhxghbn726fr4jd7q-lcms2-2.9/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/54rwkfsxwa5ip7rnm3p6v0p6fdi2xpnq-uchardet-0.0.6/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/82vdjq1zyzian71mbjmn14qiqqdsmp39-alsa-lib-1.1.9/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/dg8yd7zz2ca6kz743r3r102c1sv2ql3y-libxkbcommon-0.8.4/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/b2jfg4fxvgj32qjf4ajii98sr8fjhwpx-libXv-1.0.11/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/svb4fjv50x4h8rgpjlh8gidkzj1fbkxn-libbluray-1.1.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/p1sqfncdf7023ikk7fz02zmrbssrqn9v-lua-5.2.4/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/w3wqang215is14xqajycbxmd52b44qkw-zlib-1.2.11/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/f988ys8pc0i328s36hbfb281x161ni6h-libjpeg-turbo-2.0.2/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/bp6xrq5jks9wdn1anpn7ynqqsa4853rf-shaderc-2019.0-lib/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/hdnl705dlqk5rmivj8kzv1gvp6lna71c-vulkan-loader-1.1.106/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] openat(AT_FDCWD, "/nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib/libcuda.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  5594] write(2, "Cannot load libcuda.so.1\n", 25Cannot load libcuda.so.1
) = 25
```
**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69-hardened, NixOS, 19.09.git.56e47d7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - channels(at): `""`
 - nixpkgs: `/var/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67780
