From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: facetimehd-firmware can't be built: url for osxupd10.11.5.dmg returns 404
Date: Fri, 25 Oct 2019 13:17:30 +0000
Message-ID: <71952.c546349879@nixpkgs.nixlore.dev>
In-Reply-To: <71952@nixpkgs.nixlore.dev>
References: <71952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71952#issuecomment-546349879
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on 3 laptops 
As mentioned in above post issue is related to enableAllFirmware = true;
Chnaging to enableRedistributableFirmware = true; fixed the issue for now

```
building '/nix/store/95bnws5gk341a3kf723hhvi1sn75r9mw-nixos-manual-combined.drv'...
building '/nix/store/d5a7whblmd2m1na3izd7n0khaflid5cr-nvidia-x11-435.21-5.3.7.drv'...
building '/nix/store/knsq6cz6wdsmg4z9pml0glgarchzzx0j-nvidia-x11-435.21.drv'...
building '/nix/store/55p8yxb2xsbw067xd4bmxp7gc1id8dfw-osxupd10.11.5.dmg.drv'...
unpacking sources
tail: error writing 'standard output': Broken pipe
Creating directory NVIDIA-Linux-x86_64-435.21
unpacking sources
tail: error writing 'standard output': Broken pipe
Creating directory NVIDIA-Linux-x86_64-435.21

trying https://support.apple.com/downloads/DL1877/en_US/osxupd10.11.5.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

/nix/store/2gr2ij2dh2sr5jq7hi377ggnqljc5vrm-manual-combined/manual-combined.xml validates

trying http://www.lwfinger.com/b43-firmware/broadcom-wl-6.30.163.46.tar.bz2

trying https://developer.nvidia.com/compute/cuda/9.2/Prod2/local_installers/cuda_9.2.148_396.37_linux
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://www.lwfinger.com/b43-firmware/broadcom-wl-5.100.138.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 435.21/nix/store/rbkl5y5bi9kbgcj26pxqbdp9nx3jmnjw-NVIDIA-Linux-x86_64-435.21.run: line 699: /build/makeself.ptWCsPVi/xz: No such file or directory
tail: error writing 'standard output': Broken pipe
/nix/store/rbkl5y5bi9kbgcj26pxqbdp9nx3jmnjw-NVIDIA-Linux-x86_64-435.21.run: line 690: /dev/tty: No such device or address

/nix/store/ya7i4fq09q27mkf0jc5g9n6mld6q9wdn-builder.sh: line 10:     5 Terminated              sh $src -x
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 435.21/nix/store/rbkl5y5bi9kbgcj26pxqbdp9nx3jmnjw-NVIDIA-Linux-x86_64-435.21.run: line 699: /build/makeself.It8P4RSE/xz: No such file or directory
/nix/store/rbkl5y5bi9kbgcj26pxqbdp9nx3jmnjw-NVIDIA-Linux-x86_64-435.21.run: line 690: /dev/tty: No such device or address

tail: error writing 'standard output': Broken pipe
/nix/store/ya7i4fq09q27mkf0jc5g9n6mld6q9wdn-builder.sh: line 10:     5 Terminated              sh $src -x
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download osxupd10.11.5.dmg from any mirror
builder for '/nix/store/55p8yxb2xsbw067xd4bmxp7gc1id8dfw-osxupd10.11.5.dmg.drv' failed with exit code 1
cannot build derivation '/nix/store/3xn8vykqpsl1wijindxz8677djyc2hh1-facetimehd-firmware-1.43_4.drv': 1 dependencies couldn't be built
building '/nix/store/5rn9mckf52dw3d6i3gg0fcdk3kqdf05x-pOBIoZ2LrCB3rDohMxoYGnbN14EHOgD7_30.snap.drv'...
building '/nix/store/jcyxsf1cagav1sg4rzmb9v0fa6n3yrvh-passwd.pam.drv'...
building '/nix/store/b7l89i77yimiwn0p3glfgy3720py7s1n-perl-5.30.0_fish-completions.drv'...
cannot build derivation '/nix/store/qbjls8dqrin1bq5ja220d2zfsx6dyci5-firmware.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/58mkydb655vfdf6fhn6fxs69w939j7f2-nixos-system-nixos-19.09.907.f6dac808387.drv': 1 dependencies couldn't be built
error: build of '/nix/store/58mkydb655vfdf6fhn6fxs69w939j7f2-nixos-system-nixos-19.09.907.f6dac808387.drv' failed
```

another example
```
building '/nix/store/0z5v29bdzxzl989lmaf440m0zqxgzjmm-python3-3.7.5-env.drv'...
building '/nix/store/wx1svrchcgxfjaljxi0jr4dhra6y47xj-rsync-3.1.3_fish-completions.drv'...
unpacking sources
unpacking source archive /nix/store/gnxwp20a5ya1laxvxrciagqqcpv6xv1n-source
unpacking sources
tail: error writing 'standard output': Broken pipe
Creating directory NVIDIA-Linux-x86_64-435.21

trying https://support.apple.com/downloads/DL1877/en_US/osxupd10.11.5.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
created 669 symlinks in user environment
unpacking sources
Creating directory pkg
building '/nix/store/c9zj51r7yllpy1wm0h3867d2bv9szrxz-etc-nixos-env-preinit.fish.drv'...
building '/nix/store/qrikp26kyll0358smdndq54ig4vyx8sa-etc-profile.drv'...
building '/nix/store/nags73k9fhh644i1gdg3p525bq8ns5sg-rtkit-0.11_fish-completions.drv'...
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 435.21/nix/store/rbkl5y5bi9kbgcj26pxqbdp9nx3jmnjw-NVIDIA-Linux-x86_64-435.21.run: line 699: /build/makeself.XaNVEO3x/xz: No such file or directory
/nix/store/rbkl5y5bi9kbgcj26pxqbdp9nx3jmnjw-NVIDIA-Linux-x86_64-435.21.run: line 690: /dev/tty: No such device or address

tail: error writing 'standard output': Broken pipe
/nix/store/ya7i4fq09q27mkf0jc5g9n6mld6q9wdn-builder.sh: line 10:     5 Terminated              sh $src -x
building '/nix/store/zbgsmbci2dssy4s91xp8gp95562hybnp-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22_fish-completions.drv'...
Writing /nix/store/n0a15nmv5p94ibscr69fas1a85800wk5-manual-olinkdb/manual.db for book(book-home-manager-manual)
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download osxupd10.11.5.dmg from any mirror
builder for '/nix/store/55p8yxb2xsbw067xd4bmxp7gc1id8dfw-osxupd10.11.5.dmg.drv' failed with exit code 1
cannot build derivation '/nix/store/3xn8vykqpsl1wijindxz8677djyc2hh1-facetimehd-firmware-1.43_4.drv': 1 dependencies couldn't be built
building '/nix/store/rwamf5q4jpwmxx1l9zrnjymkblaxjbd2-setxkbmap-1.3.1_fish-completions.drv'...
cannot build derivation '/nix/store/qbjls8dqrin1bq5ja220d2zfsx6dyci5-firmware.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lnfin0zndlsm1b5zxfskjk6z6n1gn4zw-nixos-system-hp-nixos-19.09.907.f6dac808387.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lnfin0zndlsm1b5zxfskjk6z6n1gn4zw-nixos-system-hp-nixos-19.09.907.f6dac808387.drv' failed
```
