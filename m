From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: free up floating point textures (patents expired), 8.1.2 -> 8.1.4
Date: Wed, 11 Jul 2018 19:34:38 +0000
Message-ID: <43378.c404285388@nixpkgs.nixlore.dev>
In-Reply-To: <43378@nixpkgs.nixlore.dev>
References: <43378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43378#issuecomment-404285388
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson build:
`nix-build {/home/pyro/src/nixpkgs} -A libGL`:
```
...
Installing /build/mesa-18.1.3/build/meson-private/gl.pc to /nix/store/s6qyr86zpk66q09qjyr0fvczvdxp73x0-mesa-noglu-18.1.3/lib/pkgconfig
Running custom install script '/build/mesa-18.1.3/bin/install_megadrivers.py /build/mesa-18.1.3/build/src/mesa/drivers/dri/libmesa_dri_drivers.so lib/dri i915_dri.so i965_dri.so radeon_dri.so r200_dri.so nouveau_vieux_dri.so'
Running custom install script '/build/mesa-18.1.3/bin/install_megadrivers.py /build/mesa-18.1.3/build/src/gallium/targets/dri/libgallium_dri.so lib/dri radeonsi_dri.so nouveau_dri.so swrast_dri.so kms_swrast_dri.so r300_dri.so r600_dri.so vmwgfx_dri.so virtio_gpu_dri.so'
Running custom install script '/build/mesa-18.1.3/bin/install_megadrivers.py /build/mesa-18.1.3/build/src/gallium/targets/vdpau/libvdpau_gallium.so lib/vdpau libvdpau_r300.so.1.0.0 libvdpau_r600.so.1.0.0 libvdpau_radeonsi.so.1.0.0 libvdpau_nouveau.so.1.0.0'
Running custom install script '/build/mesa-18.1.3/bin/install_megadrivers.py /build/mesa-18.1.3/build/src/gallium/targets/xvmc/libXvMCgallium.so lib libXvMCr600.so libXvMCnouveau.so'
Running custom install script '/build/mesa-18.1.3/bin/install_megadrivers.py /build/mesa-18.1.3/build/src/gallium/targets/va/libgallium_drv_video.so lib/dri r600_drv_video.so radeonsi_drv_video.so nouveau_drv_video.so'
mv: failed to access '/nix/store/8zzyd00lsq2fmai8x2i446djrg7an40y-mesa-noglu-18.1.3-drivers/lib/': No such file or directory
builder for '/nix/store/sgi1p1kmx6mb60j3l23yvyapqjn3jfiv-mesa-noglu-18.1.3.drv' failed with exit code 1
cannot build derivation '/nix/store/fnc3r52gz6x93y1a56r371r369amcnxv-libGL-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fnc3r52gz6x93y1a56r371r369amcnxv-libGL-1.0.0.drv' failed
```
