From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk+ fails to compile on Darwin
Date: Thu, 31 May 2018 13:21:58 +0000
Message-ID: <41314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41314
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gtk+` fails to compile on Darwin with the following error message:

```
Making all in demos
make[2]: Entering directory '/private/tmp/nix-build-gtk+-2.24.32.drv-0/gtk+-2.24.32/demos'
/nix/store/hzydmzifcahqk8v5163j61kx1w356c0s-gdk-pixbuf-2.36.12-dev/bin/gdk-pixbuf-csource --raw --build-list            \
        apple_red  ./apple-red.png      \
                gnome_foot ./gnome-foot.png     \
        > test-inline-pixbufs.h                         \
|| (rm -f test-inline-pixbufs.h && false)
failed to load "./apple-red.png": Couldn’t recognize the image file format for file “./apple-red.png”
make[2]: *** [Makefile:1018: test-inline-pixbufs.h] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gtk+-2.24.32.drv-0/gtk+-2.24.32/demos'
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gtk+-2.24.32.drv-0/gtk+-2.24.32'
make: *** [Makefile:625: all] Error 2
builder for '/nix/store/q3r1yrh0463vzjiamkkh7yqkf6iynm6l-gtk+-2.24.32.drv' failed with exit code 2
error: build of '/nix/store/q3r1yrh0463vzjiamkkh7yqkf6iynm6l-gtk+-2.24.32.drv' failed
```

### Steps to reproduce

```shell
git clone git@github.com:NixOS/nixpkgs.git
cd nixpkgs
nix-env -f . -i gtk\\+
```

## Technical details

git version: 56023ac0ba5d24708a32

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixpkgs-18.09pre133932.ee28e35ba37"`
 - channels(smaret): `""`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41314
