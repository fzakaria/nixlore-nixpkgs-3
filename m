From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] GNOME: 3.22 -> 3.24
Date: Sun, 23 Jul 2017 00:18:06 +0000
Message-ID: <26879.c317219306@nixpkgs.nixlore.dev>
In-Reply-To: <26879@nixpkgs.nixlore.dev>
References: <26879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26879#issuecomment-317219306
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the best way to test this?

I've tried the following:

```
$ git remote add lheckemann git@github.com:lheckemann/nixpkgs.git
$ git fetch lheckermann && git checkout lheckemann/gnome-3.24
$ sudo nixos-rebuild build -I nixpkgs=.
```

which fails due to unrelated problems with `rustc`, and

```
$ nix-build -A pkgs.gnome3_24 -I nixpkgs=.
```

with

```
$ cat ~/.nixpkgs/config.nix
{
  allowBroken = true;
  permittedInsecurePackages = [
    "webkitgtk-2.4.11"
  ];
}
```

which fails with:

```
checking for a BSD-compatible install... /nix/store/c6hdfpvm1mamgks4x4h7z0fnihi9rn0i-coreutils-8.27/bin/install -c
checking whether build environment is sane... /nix/store/yhf350xdzv68rz52fpx0kc19y5f552s5-binutils-2.28/bin/ld: cannot find -lcrack
collect2: error: ld returned 1 exit status
make[5]: *** [Makefile:665: frob-account-dialog] Error 1
make[5]: Leaving directory '/tmp/nix-build-gnome-control-center-3.24.2.drv-0/gnome-control-center-3.24.2/panels/user-accounts'
make[4]: *** [Makefile:854: all-recursive] Error 1
make[4]: Leaving directory '/tmp/nix-build-gnome-control-center-3.24.2.drv-0/gnome-control-center-3.24.2/panels/user-accounts'
make[3]: *** [Makefile:606: all] Error 2
make[3]: Leaving directory '/tmp/nix-build-gnome-control-center-3.24.2.drv-0/gnome-control-center-3.24.2/panels/user-accounts'
make[2]: *** [Makefile:473: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-gnome-control-center-3.24.2.drv-0/gnome-control-center-3.24.2/panels'
make[1]: *** [Makefile:537: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-gnome-control-center-3.24.2.drv-0/gnome-control-center-3.24.2'
make: *** [Makefile:469: all] Error 2
builder for ‘/nix/store/h58ifcl82qxj5qr2m8d3il6c6gpdgr69-gnome-control-center-3.24.2.drv’ failed with exit code 2
error: build of ‘/nix/store/h58ifcl82qxj5qr2m8d3il6c6gpdgr69-gnome-control-center-3.24.2.drv’ failed
```
