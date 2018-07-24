From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KiCAD/Pcbnew crashes in OpenGL mode
Date: Tue, 24 Jul 2018 15:28:07 +0000
Message-ID: <44057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44057
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Kicad/Pcbnew crashes once user switches to OpenGL mode.

### Steps to reproduce

Open Kicad > Start Pcbnew (`Tools` > `Run Pcbnew`)

In Pcbnew > `View` > `Switch Canvas to OpenGL`

## Technical details

```
brodul:plastic96_56/ $ kicad plastic96_56.pro                                                                                                                                                                                          [17:17:51]
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: i965_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: i965
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
The program 'kicad' received an X Window System error.
This probably reflects a bug in the program.
The error was 'BadValue (integer parameter out of range for operation)'.
  (Details: serial 34304 error_code 2 request_code 155 minor_code 24)
  (Note to programmers: normally, X errors are reported asynchronously;
   that is, you will receive the error a while after causing it.
   To debug your program, run it with the --sync command line
   option to change this behavior. You can then get a meaningful
   backtrace from your debugger if you break on the gdk_x_error() function.)
[1]    28475 segmentation fault  kicad plastic96_56.pro
brodul:plastic96_56/ $ echo $LD_LIBRARY_PATH                                                                                                                                                                                           
/run/opengl-driver/lib
brodul:plastic96_56/ $ ls /run/opengl-driver/lib                                                                                                                                                                                       
bellagio        libEGL_mesa.so        libGLX_mesa.so        libtxc_dxtn.so        libvulkan_intel.so   libxatracker.so        libXvMCgallium.so.1      libXvMCnouveau.so.1.0    libXvMCr600.so.1.0
d3d             libEGL_mesa.so.0      libGLX_mesa.so.0      libtxc_dxtn.so.0      libvulkan_radeon.la  libxatracker.so.2      libXvMCgallium.so.1.0.0  libXvMCnouveau.so.1.0.0  libXvMCr600.so.1.0.0
dri             libEGL_mesa.so.0.0.0  libGLX_mesa.so.0.0.0  libtxc_dxtn.so.0.0.0  libvulkan_radeon.so  libxatracker.so.2.3.0  libXvMCnouveau.so        libXvMCr600.so           pkgconfig
libEGL_mesa.la  libGLX_mesa.la        libtxc_dxtn.la        libvulkan_intel.la    libxatracker.la      libXvMCgallium.so      libXvMCnouveau.so.1      libXvMCr600.so.1         vdpau
brodul:plastic96_56/ $ ls /run/opengl-driver/lib/dri                                                                                                                                                                                   
gallium_dri.so        i915_dri.so  kms_swrast_dri.so    nouveau_dri.so        nouveau_vieux_dri.so  r300_dri.so  r600_drv_video.so  radeonsi_dri.so        swrast_dri.so      vmwgfx_dri.so
gallium_drv_video.so  i965_dri.so  mesa_dri_drivers.so  nouveau_drv_video.so  r200_dri.so           r600_dri.so  radeon_dri.so      radeonsi_drv_video.so  virtio_gpu_dri.so
brodul:plastic96_56/ $ ls /run/opengl-driver/lib/dri/i915_dri.so                                                                                                                                                                       
/run/opengl-driver/lib/dri/i915_dri.so
brodul:plastic96_56/ $ ls -la /run/opengl-driver/lib/dri/i915_dri.so                                                                                                                                                                   
lrwxrwxrwx 1 root root 14 Jan  1  1970 /run/opengl-driver/lib/dri/i915_dri.so -> gallium_dri.so

brodul:~/ $ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/svqz53x33gsjh41h357azm8fk755ynma-bash-interactive-4.4-p23-dev
copying path '/nix/store/svqz53x33gsjh41h357azm8fk755ynma-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(brodul): `"nixpkgs-unstable-18.03pre126020.931a0b8be80, nixos-17.09pre106117.c90998d5cf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44057
