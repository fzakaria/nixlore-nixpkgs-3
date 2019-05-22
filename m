From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk{2,3}-x11 fails to build on Darwin
Date: Wed, 22 May 2019 15:26:05 +0000
Message-ID: <61891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61891
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gtk{2,3}-x11` fails to build on Darwin with the following message:

```
checking for CAIRO_BACKEND... no
configure: error: Package requirements (cairo-xlib >= 1.6) were not met:

No package 'cairo-xlib' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables CAIRO_BACKEND_CFLAGS
and CAIRO_BACKEND_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
builder for '/nix/store/dnay7nf0f9g6kli435ibgx8ic5yym67l-gtk+-2.24.32.drv' failed with exit code 1
error: build of '/nix/store/dnay7nf0f9g6kli435ibgx8ic5yym67l-gtk+-2.24.32.drv' failed
```

[Last successful evaluation on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/gtk2-x11.x86_64-darwin) was on April 20. 

### Steps to reproduce

```
% nix-build -I. -A gtk2-x11
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(smaret): `"nixpkgs-19.03pre170546.0f43790d2ce"`
 - nixpkgs: `/nix/store/381kbvy7byjv28l0knxb3s4g9mdmjwi7-master.tar.gz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61891
