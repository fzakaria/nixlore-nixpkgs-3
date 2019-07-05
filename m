From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: build fails on stable (URL broken)
Date: Fri, 05 Jul 2019 20:57:48 +0000
Message-ID: <64356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64356
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It's this issue again:

```
Checking that all programs called by relative paths in udev rules exist in /nix/store/nih5bga6fwphwm1la0wy2pxnv2wng675-systemd-239.20190219/lib/udev... OK
Checking that all programs called by absolute paths in udev rules exist... OK

trying http://repo.steampowered.com/steamrt/pool/main/g/gcc-5/gcc-5-base_5.4.0-7.really.6+steamrt1.1+srt2_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/khyj03mz00q357nx3dw8hniwf5kdwk3y-libcomerr2.deb.drv'...

trying http://repo.steampowered.com/steamrt/pool/main/e/e2fsprogs/libcomerr2_1.42-1ubuntu2.3+srt1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://abbradar.net/steamrt/pool/main/g/gcc-5/gcc-5-base_5.4.0-7.really.6+steamrt1.1+srt2_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://abbradar.net/steamrt/pool/main/g/gcc-5/gcc-5-base_5.4.0-7.really.6+steamrt1.1+srt2_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/e/e2fsprogs/libcomerr2_1.42-1ubuntu2.3+srt1_i386.deb
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://abbradar.net/steamrt/pool/main/e/e2fsprogs/libcomerr2_1.42-1ubuntu2.3+srt1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   162  100   162    0     0    566      0 --:--:-- --:--:-- --:--:--   566
100   162  100   162    0     0    532      0 --:--:-- --:--:-- --:--:--   532
100   162  100   162    0     0    568      0 --:--:-- --:--:-- --:--:--   566
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://abbradar.net/steamrt/pool/main/e/e2fsprogs/libcomerr2_1.42-1ubuntu2.3+srt1_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download gcc-5-base.deb from any mirror
builder for '/nix/store/qvkymaxh2gny22bvcglzaga2niihi891-gcc-5-base.deb.drv' failed with exit code 1
building '/nix/store/2smbkxdvrf5gz9lg3cv8d9bhknicwky7-libgcc1.deb.drv'...
building '/nix/store/sr3rg53ciy76n33ll9qyscr6ljwf4h63-libgomp1.deb.drv'...
cannot build derivation '/nix/store/aghh1zqyn176ri01ca9r430ski40z4i1-steam-runtime.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bnrmykgax0dmxh8hny5j2skkp8l0j7h1-steam-runtime-2016-08-13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fkyj8mw5sv8w1l4m3fsr4sqspycn70sz-steam-runtime-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0jy9cgblbzf3ian89bxrg4rwrd7yq1bg-steam-run-usr-target.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ksvjrxavvbavhk3fw9860nhw8i5590h5-steam-usr-target.drv': 1 dependencies couldn't be built
building '/nix/store/72l98mxm6ziipxw617lasxw4g9w772l0-nix.conf.drv'...
building '/nix/store/8apcshlh3x8w8jnn2wds33nr4238vmsz-nvidia-x11-415.27-4.19.34.drv'...
cannot build derivation '/nix/store/v6d89bss13i82d3kq8xzrirsa6zg1saz-steam-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ci9d0y26l1wvjs9770i59ajysz87p10g-steam-run-fhs.drv': 1 dependencies couldn't be built
building '/nix/store/nzaxcnnf7sk7wfma98qj3mnwqg576w3l-unit-docker.service.drv'...
building '/nix/store/69cd1z0krzyshvg3ccypxq02r7d7lvs4-unit-nix-optimise.service.drv'...
cannot build derivation '/nix/store/s1nsgbbpi8xcjv9bqqpgczizlksvs7ja-steam-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zx0nj90cxynl9gbrp0x5l601sf23lvhn-steam-run-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/46w6xnwaih135zhdiz31y8d3j41kl1bv-steam-run.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xj44vy9bgdmvqc8br0h2j5x9l1hr9dgs-steam.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w7s14ww3h5ybxhnp5lciq1ydw9azp95m-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w3m14ciy6hnbgcyw91lsh2jhy5jvkadg-nixos-system-gaming-19.03.git.b3318aa.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w3m14ciy6hnbgcyw91lsh2jhy5jvkadg-nixos-system-gaming-19.03.git.b3318aa.drv' failed
```

cc @abbradar 

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.173028.7152cb297ad (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173028.7152cb297ad, nixos-hardware, nixos-unstable-19.09pre184359.73392e79aa6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64356
