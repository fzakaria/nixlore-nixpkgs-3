From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -p pythonPackages.sounddevice: patching failed
Date: Sat, 20 Apr 2019 00:34:20 +0000
Message-ID: <59909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59909
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

sounddevice patching fails on unstable @FRidh 

### Steps to reproduce

`nix-shell -p pythonPackages.sounddevice`

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.30, NixOS, 19.09pre173349.07b42ccf2de (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"home-manager, nixos-19.09pre175916.1fc591f9a5b"`
 - channels(tyler): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


```
> nix-shell -p pythonPackages.sounddevice
these derivations will be built:
  /nix/store/2h6vhj06iwscjy395hq78aikg7aslmbm-fix-portaudio-library-path.patch.drv
  /nix/store/8z84sr68bk8m9ir6iazh7kq57aa0xz3n-python2.7-sounddevice-0.3.12.drv
these paths will be fetched (4.49 MiB download, 29.75 MiB unpacked):
  /nix/store/d63lm0iqkxslpqb4c8f76zr1l2rd5kp8-hook
  /nix/store/g3mckvqyi4ig3hfsb578m5gncgs0lshz-portaudio-190600-20161030
  /nix/store/h13jb8pjmdcm03shbyg2cabqxq58ggi0-python2.7-bootstrapped-pip-19.0.3
  /nix/store/v48k2iwm3526d3aw556gm6l2pla59ij6-python2.7-numpy-1.16.2
copying path '/nix/store/d63lm0iqkxslpqb4c8f76zr1l2rd5kp8-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/g3mckvqyi4ig3hfsb578m5gncgs0lshz-portaudio-190600-20161030' from 'https://cache.nixos.org'...
copying path '/nix/store/h13jb8pjmdcm03shbyg2cabqxq58ggi0-python2.7-bootstrapped-pip-19.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/v48k2iwm3526d3aw556gm6l2pla59ij6-python2.7-numpy-1.16.2' from 'https://cache.nixos.org'...
building '/nix/store/2h6vhj06iwscjy395hq78aikg7aslmbm-fix-portaudio-library-path.patch.drv'...
building '/nix/store/8z84sr68bk8m9ir6iazh7kq57aa0xz3n-python2.7-sounddevice-0.3.12.drv'...
unpacking sources
unpacking source archive /nix/store/v86xdm0aq2hjl2n9gr64yfgp3z7hm1dy-sounddevice-0.3.12.tar.gz
source root is sounddevice-0.3.12
setting SOURCE_DATE_EPOCH to timestamp 1535879304 of file sounddevice-0.3.12/sounddevice.egg-info/zip-safe
patching sources
applying patch /nix/store/r2zffy62z2wilimlzx712cc0yd7l4yyg-fix-portaudio-library-path.patch
patching file sounddevice.py
Hunk #1 FAILED at 58.
1 out of 1 hunk FAILED -- saving rejects to file sounddevice.py.rej
builder for '/nix/store/8z84sr68bk8m9ir6iazh7kq57aa0xz3n-python2.7-sounddevice-0.3.12.drv' failed with exit code 1
error: build of '/nix/store/8z84sr68bk8m9ir6iazh7kq57aa0xz3n-python2.7-sounddevice-0.3.12.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59909
