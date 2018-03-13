From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tar error when building google-chrome-dev
Date: Tue, 13 Mar 2018 10:49:45 +0000
Message-ID: <36904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36904
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description



### Steps to reproduce

```
nix-channel --update
nix-env -iA nixpkgs.google-chrome-dev
```

The error message:

```
building '/nix/store/7znw9d5k7w9k831w83jxpjcdb0zl05gm-google-chrome-unstable_66.0.3350.0-1_amd64.deb.drv'...

trying https://dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-unstable/google-chrome-unstable_66.0.3350.0-1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 50.9M  100 50.9M    0     0  21.1M      0  0:00:02  0:00:02 --:--:-- 21.1M
copying path '/nix/store/y2ckrbz9sm236wk9fbbv7xn2va0lqmjc-pango-1.40.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8i9v30qbx1ckm30z4x1114kbb9wvg7mh-gtk+3-3.22.26-dev' from 'https://cache.nixos.org'...
building '/nix/store/cdbiipdgf7lkamlkj1d8h3jfamii6b3g-google-chrome-dev-66.0.3350.0.drv'...
unpacking sources
tar: ./opt/google/chrome-unstable/chrome-sandbox: Cannot change mode to rwsr-xr-x: Operation not permitted
tar: Exiting with failure status due to previous errors
builder for '/nix/store/cdbiipdgf7lkamlkj1d8h3jfamii6b3g-google-chrome-dev-66.0.3350.0.drv' failed with exit code 2
error: build of '/nix/store/cdbiipdgf7lkamlkj1d8h3jfamii6b3g-google-chrome-dev-66.0.3350.0.drv' failed
```

## Technical details

System info:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.0-36-generic, Alpine Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0pre5968_a6c0b773`
 - channels(root): `"nixpkgs-18.03pre130569.7a04c2ca296"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36904
