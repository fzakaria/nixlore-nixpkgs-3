From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Fri, 21 Feb 2020 11:13:33 +0000
Message-ID: <80702.c589610290@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-589610290
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


My `hardware-configuration.nix`:
```
  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "sd_mod" "rtsx_pci_sdmmc" ];
  boot.kernelModules = [ "kvm-intel" ];
  boot.extraModulePackages = [ ];
  boot.blacklistedKernelModules = ["mei_wdt"];
```
I rollbacked to previous working NixOS generation and I have this:
```
➜  ~ glxinfo | grep -i vendor                                                                                                              ~
server glx vendor string: SGI
client glx vendor string: Mesa Project and SGI
    Vendor: Intel Open Source Technology Center (0x8086)
OpenGL vendor string: Intel Open Source Technology Center
```
strace for alacritty (working now):
```                                                                                                      
2610  openat(AT_FDCWD, "/run/opengl-driver/share/glvnd/egl_vendor.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 8
2610  openat(AT_FDCWD, "/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json", O_RDONLY) = 8
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/tls/haswell/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  stat("/run/opengl-driver/lib/tls/haswell/x86_64", 0x7ffd6b7bea10) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/tls/haswell/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  stat("/run/opengl-driver/lib/tls/haswell", 0x7ffd6b7bea10) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/tls/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  stat("/run/opengl-driver/lib/tls/x86_64", 0x7ffd6b7bea10) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/tls/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  stat("/run/opengl-driver/lib/tls", 0x7ffd6b7bea10) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/haswell/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  stat("/run/opengl-driver/lib/haswell/x86_64", 0x7ffd6b7bea10) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/haswell/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  stat("/run/opengl-driver/lib/haswell", 0x7ffd6b7bea10) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  stat("/run/opengl-driver/lib/x86_64", 0x7ffd6b7bea10) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = 8
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/dri/tls/i965_dri.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
2610  openat(AT_FDCWD, "/run/opengl-driver/lib/dri/i965_dri.so", O_RDONLY|O_CLOEXEC) = 9
2617  write(1, " alacritty_opengl.log\t\t\t drivers"..., 50 <unfinished ...>
2618  read(13, " alacritty_opengl.log\t\t\t drivers"..., 65536) = 90
```
Seems like `i965_dri.so` is being used. I have this in `/run/opengl-driver/lib/dri/`
```
-r-xr-xr-x 6 root root 13968872 Jan  1  1970 i915_dri.so*
-r-xr-xr-x 6 root root 13968872 Jan  1  1970 i965_dri.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 kms_swrast_dri.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 nouveau_dri.so*
-r-xr-xr-x 4 root root 10185608 Jan  1  1970 nouveau_drv_video.so*
-r-xr-xr-x 6 root root 13968872 Jan  1  1970 nouveau_vieux_dri.so*
-r-xr-xr-x 6 root root 13968872 Jan  1  1970 r200_dri.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 r300_dri.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 r600_dri.so*
-r-xr-xr-x 4 root root 10185608 Jan  1  1970 r600_drv_video.so*
-r-xr-xr-x 6 root root 13968872 Jan  1  1970 radeon_dri.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 radeonsi_dri.so*
-r-xr-xr-x 4 root root 10185608 Jan  1  1970 radeonsi_drv_video.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 swrast_dri.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 virtio_gpu_dri.so*
-r-xr-xr-x 9 root root 17878056 Jan  1  1970 vmwgfx_dri.so*
```
So I'll add `i965` to `kernelModules` and see if it works.
