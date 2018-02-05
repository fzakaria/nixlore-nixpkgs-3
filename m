From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 4.15 breakage tracking
Date: Mon, 05 Feb 2018 05:50:11 +0000
Message-ID: <34459.c362988176@nixpkgs.nixlore.dev>
In-Reply-To: <34459@nixpkgs.nixlore.dev>
References: <34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34459#issuecomment-362988176
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when i tried doing a nixos-rebuild switch  --upgrade on 18.03 i get this error.
```
Checking for AA ... /tmp/nix-build-virtualbox-modules-5.1.26-4.15.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.c: In function 'VBoxHost_RTTimerCreateEx':
/tmp/nix-build-virtualbox-modules-5.1.26-4.15.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.c:1588:13: error: implicit declaration of function 'init_timer_pinned' [-Werror=implicit-function-declaration]
             init_timer_pinned(&pTimer->aSubTimers[iCpu].u.Std.LnxTimer);
             ^~~~~~~~~~~~~~~~~
/tmp/nix-build-virtualbox-modules-5.1.26-4.15.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.c:1592:52: error: 'struct timer_list' has no member named 'data'
             pTimer->aSubTimers[iCpu].u.Std.LnxTimer.data        = (unsigned long)&pTimer->aSubTimers[iCpu];
                                                    ^
/tmp/nix-build-virtualbox-modules-5.1.26-4.15.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.c:1593:65: error: assignment from incompatible pointer type [-Werror=incompatible-pointer-types]
             pTimer->aSubTimers[iCpu].u.Std.LnxTimer.function    = rtTimerLinuxStdCallback;
                                                                 ^
cc1: some warnings being treated as errors
make[4]: *** [/nix/store/w8ydvrifxir2bwr1n44ydnqgqn8d9vyd-linux-4.15-dev/lib/modules/4.15.0/source/scripts/Makefile.build:317: /tmp/nix-build-virtualbox-modules-5.1.26-4.15.drv-0/virtualbox-5.1.26-modsrc/vboxdrv/r0drv/linux/timer-r0drv-linux.o] Error 1
make[3]: *** [/nix/store/w8ydvrifxir2bwr1n44ydnqgqn8d9vyd-linux-4.15-dev/lib/modules/4.15.0/source/scripts/Makefile.build:575: /tmp/nix-build-virtualbox-modules-5.1.26-4.15.drv-0/virtualbox-5.1.26-modsrc/vboxdrv] Error 2
make[2]: *** [/nix/store/w8ydvrifxir2bwr1n44ydnqgqn8d9vyd-linux-4.15-dev/lib/modules/4.15.0/source/Makefile:1508: _module_/tmp/nix-build-virtualbox-modules-5.1.26-4.15.drv-0/virtualbox-5.1.26-modsrc] Error 2
make[1]: *** [Makefile:146: sub-make] Error 2
make: *** [Makefile:24: __sub-make] Error 2
```
