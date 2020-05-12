From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: don't build with kernel 4.14
Date: Tue, 12 May 2020 11:35:05 +0000
Message-ID: <36802.c627287415@nixpkgs.nixlore.dev>
In-Reply-To: <36802@nixpkgs.nixlore.dev>
References: <36802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36802#issuecomment-627287415
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver builds when i naively rebuild from the fork. It get login screen (lightdm), but when i login, i have a black screen with a cursor and many errors in syslog. That might be related to Pantheon desktop at that state.

`nixos-rebuild switch -I nixpkgs=https://api.github.com/repos/jerith666/nixpkgs/tarball/efdb660083047d7016e8fd3c1f14e09440d362c`

With MATE desktop, it works! I can open the ATI settings.

I tried to cherry-pick the changes onto master, but the build fails. Probably more patches are needed now for latest X11 etc.

Here is the latest state: https://github.com/davidak/nixpkgs/tree/ati_unfree

```
...
make[1]: Leaving directory '/build/xorg-server-1.17.4/exa'
Making all in glamor
make[1]: Entering directory '/build/xorg-server-1.17.4/glamor'
  CC       glamor.lo
In file included from /nix/store/2w4kby6pnscgdsbay9xzb2nrifcjml1r-libglvnd-1.3.1-dev/include/EGL/eglplatform.h:128,
                 from /nix/store/8gfmj7xbxbl7wbcqfhkxla35hsnhi02h-epoxy-1.5.4-dev/include/epoxy/egl_generated.h:11,
                 from /nix/store/8gfmj7xbxbl7wbcqfhkxla35hsnhi02h-epoxy-1.5.4-dev/include/epoxy/egl.h:46,
                 from glamor_priv.h:43,
                 from glamor.c:36:
/nix/store/6w463c8dh0qzf5l2lz42k683nl46bkp9-libX11-1.6.8-dev/include/X11/Xlib.h:222:2: error: conflicting types for 'GC'
  222 | *GC;
      |  ^~
In file included from glamor.h:34,
                 from glamor_priv.h:32,
                 from glamor.c:36:
../include/gcstruct.h:289:3: note: previous declaration of 'GC' was here
  289 | } GC;
      |   ^~
make[1]: *** [Makefile:736: glamor.lo] Error 1
make[1]: Leaving directory '/build/xorg-server-1.17.4/glamor'
make: *** [Makefile:771: all-recursive] Error 1
builder for '/nix/store/w98ng0bns48cwgd89g2ycmrgc6ki3534-xorg-server-1.17.4.drv' failed with exit code 2
cannot build derivation '/nix/store/vs3h4aic2114bcs89afxgl1xfspp0wq9-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yfr2skhqhav6f8z0qygirhyrsmgs9jsq-xf86-input-evdev-2.10.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/27257hhsh7fi79n51ciajgcvdq502915-xserver-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d930xfpiz41d34f0b342pp6myq56sxpk-xsession-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0r48ksc29i4zqx8sgz4ws9hma194cj7d-nixos-system-imac-20.09.git.58ec917cfddM.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0r48ksc29i4zqx8sgz4ws9hma194cj7d-nixos-system-imac-20.09.git.58ec917cfddM.drv' failed
```

```
  hardware.cpu.intel.updateMicrocode = true;
  # use latest kernel to have best performance
  #boot.kernelPackages = pkgs.linuxPackages_latest;
  # try older kernel for ati driver to work
  boot.kernelPackages = pkgs.linuxPackages_4_19;
  # build fails with any kernel https://github.com/NixOS/nixpkgs/issues/36802
  services.xserver.videoDrivers = [ "ati_unfree" ];
  nixpkgs.config.allowUnfree = true;

  # build fails
  services.xserver.useGlamor = lib.mkForce false;
  services.xserver.desktopManager.pantheon.enable = lib.mkForce false;
  #services.xserver.desktopManager.gnome3.enable = true;
  #services.xserver.desktopManager.gnome3.debug = true;
  #services.xserver.desktopManager.gnome3.flashback.enableMetacity = true;

  services.xserver.desktopManager.mate.enable = true;
  services.xserver.desktopManager.mate.debug = true;
```
