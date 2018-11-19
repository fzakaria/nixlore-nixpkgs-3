From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy340 broken on 18.09 with Linux 4.19.2
Date: Mon, 19 Nov 2018 10:48:58 +0000
Message-ID: <50707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50707
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Our current legacy nvidia driver of the 340 branch does not work with kernel version 4.19.2:
```
[…]
/nix/store/92q2v3lr0ls0p7j3sk0drp05iga3yazs-linux-4.19.2-dev/lib/modules/4.19.2/source/include/linux/rtc.h: In function 'rtc_tv_nsec_ok':
/nix/store/92q2v3lr0ls0p7j3sk0drp05iga3yazs-linux-4.19.2-dev/lib/modules/4.19.2/source/include/linux/rtc.h:245:22: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
  if (to_set->tv_nsec < TIME_SET_NSEC_FUZZ) {
                      ^
/nix/store/92q2v3lr0ls0p7j3sk0drp05iga3yazs-linux-4.19.2-dev/lib/modules/4.19.2/source/include/linux/rtc.h:250:22: warning: comparison between signed and unsigned integer expressions [-Wsign-compare]
  if (to_set->tv_nsec > NSEC_PER_SEC - TIME_SET_NSEC_FUZZ) {
                      ^
/build/kernel/nv.c: In function 'nv_start_rc_timer':
/build/kernel/nv.c:2407:5: error: implicit declaration of function 'init_timer'; did you mean 'init_timers'? [-Werror=implicit-function-declaration]
     init_timer(&nvl->rc_timer);
     ^~~~~~~~~~
     init_timers
/build/kernel/nv.c:2408:28: error: assignment from incompatible pointer type [-Werror=incompatible-pointer-types]
     nvl->rc_timer.function = nvidia_rc_timer;
                            ^
/build/kernel/nv.c:2409:18: error: 'struct timer_list' has no member named 'data'
     nvl->rc_timer.data = (unsigned long) nvl;
                  ^
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/92q2v3lr0ls0p7j3sk0drp05iga3yazs-linux-4.19.2-dev/lib/modules/4.19.2/source/scripts/Makefile.build:306: /build/kernel/nv.o] Error 1
make[2]: *** [/nix/store/92q2v3lr0ls0p7j3sk0drp05iga3yazs-linux-4.19.2-dev/lib/modules/4.19.2/source/Makefile:1517: _module_/build/kernel] Error 2
make[2]: Leaving directory '/nix/store/92q2v3lr0ls0p7j3sk0drp05iga3yazs-linux-4.19.2-dev/lib/modules/4.19.2/build'
make[1]: *** [Makefile:146: sub-make] Error 2
make[1]: Leaving directory '/nix/store/92q2v3lr0ls0p7j3sk0drp05iga3yazs-linux-4.19.2-dev/lib/modules/4.19.2/source'
NVIDIA: left KBUILD.
nvidia.ko failed to build!
```
NixOS is currently on the 340.104 version, but upstream is on 340.107:
https://www.nvidia.com/download/driverResults.aspx/135161/en-us

I hope that updating to 340.107 resolves the issue, but I don't understand how to update the different checksums for the nvidia driver.

### Steps to reproduce
```
services.xserver.videoDrivers = [ "nvidiaLegacy340" ];
boot.kernelPackages = pkgs.linuxPackages_latest;
```
## Technical details

/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 18.09.1363.b37872d4268 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1363.b37872d4268"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50707
