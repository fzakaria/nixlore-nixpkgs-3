From: "giodamelio" <giodamelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam install: cannot download libacl1.deb from any mirror
Date: Thu, 07 Feb 2019 03:35:51 +0000
Message-ID: <55374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55374
X-GitHub-Login: giodamelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to install steam and it can not find libacl1.

```
Opening shell with nixpkgs.steam avialable
builder for '/nix/store/f5yz0sfq9r8l7vsa6bykfiaizyagk3w7-dconf-gsettings-backend.deb.drv' failed with exit code 1; last 10 log lines:
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  
  trying https://abbradar.net/steamrt/pool/main/d/d-conf/dconf-gsettings-backend_0.12.0-0ubuntu1.1+srt5_amd64.deb
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:--  0:02:08 --:--:--     0curl: (7) Failed to connect to abbradar.net port 443: Connection timed out
  error: cannot download dconf-gsettings-backend.deb from any mirror
builder for '/nix/store/i630d1s9l80k8b66l8f991qb9cm1ig39-gcc-4.6-base.deb.drv' failed with exit code 1; last 10 log lines:
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  
  trying https://abbradar.net/steamrt/pool/main/g/gcc-4.6/gcc-4.6-base_4.6.3-1ubuntu5+steamrt1.1+srt1_amd64.deb
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:--  0:02:08 --:--:--     0curl: (7) Failed to connect to abbradar.net port 443: Connection timed out
  error: cannot download gcc-4.6-base.deb from any mirror
builder for '/nix/store/hcpindhxvbc97n6fl5idfkap7cl8l0gk-libacl1.deb.drv' failed with exit code 1; last 10 log lines:
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 Not Found
  
  trying https://abbradar.net/steamrt/pool/main/a/acl/libacl1_2.2.51-5ubuntu1+steamrt1.1+srt1_amd64.deb
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:--  0:02:08 --:--:--     0curl: (7) Failed to connect to abbradar.net port 443: Connection timed out
  error: cannot download libacl1.deb from any mirror
cannot build derivation '/nix/store/vgh4101k32844p4x2zp57xd56x1kgs8c-steam-runtime.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kgdcn5v6mfxmk7fndh2x4g8j4ph0gxad-steam-runtime-2016-08-13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m1qb855g55s6dz18h5si9fzjxhkl1csm-steam-runtime-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lcb3z2if1j5g7jbwvvf3gfw6x0hh8b3w-steam-usr-target.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d8gdym6lhnishgysc6gl377z77bg4i7a-steam-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vw2crgq4w02l5aqcbgd0c6zpjhczzaw9-steam-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bzvwlivfz4qrkxx0v95ddakwdcm7wkyw-steam.drv': 1 dependencies couldn't be built
[4 built (3 failed), 197 copied (1107.4 MiB), 269.4 MiB DL]
error: build of '/nix/store/bzvwlivfz4qrkxx0v95ddakwdcm7wkyw-steam.drv' failed
```

### Steps to reproduce

Install `steam` on 18.09

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.86, NixOS, 19.03pre168320.2d6f84c1090 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(giodamelio): `""`
 - channels(root): `"nixos-19.03pre168320.2d6f84c1090"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55374
