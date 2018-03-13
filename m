From: "ivan-m" <ivan-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses6 on macOS linking issue
Date: Tue, 13 Mar 2018 05:51:51 +0000
Message-ID: <36898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36898
X-GitHub-Login: ivan-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Builds failing due to linking of wrong filenames for `ncurses`.

### Steps to reproduce

No reproducible test case; this came up when trying to build all my installed packages on macOS:

```
error: getting status of '/nix/store/5vv5i8z2n5jzavfd8piv1dlnmqqm4wwb-macos/lib/libncurses.dylib.6': No such file or directory
```

Looking in that directory:

```sh
ivan /nix/store/3k06415lbla4y0q8bh3x10x4402fji2k-ncurses-6.0-20171125/lib $ ls -lh
total 468K
lrwxr-xr-x 1 root nixbld   14 Jan  1  1970 libform.dylib -> libformw.dylib
lrwxr-xr-x 1 root nixbld   16 Jan  1  1970 libform.dylib.6 -> libformw.dylib.6
-r-xr-xr-x 1 root nixbld  66K Jan  1  1970 libformw.6.dylib
lrwxr-xr-x 1 root nixbld   16 Jan  1  1970 libformw.dylib -> libformw.6.dylib
lrwxr-xr-x 1 root nixbld   14 Jan  1  1970 libmenu.dylib -> libmenuw.dylib
lrwxr-xr-x 1 root nixbld   16 Jan  1  1970 libmenu.dylib.6 -> libmenuw.dylib.6
-r-xr-xr-x 1 root nixbld  30K Jan  1  1970 libmenuw.6.dylib
lrwxr-xr-x 1 root nixbld   16 Jan  1  1970 libmenuw.dylib -> libmenuw.6.dylib
lrwxr-xr-x 1 root nixbld   17 Jan  1  1970 libncurses.dylib -> libncursesw.dylib
lrwxr-xr-x 1 root nixbld   19 Jan  1  1970 libncurses.dylib.6 -> libncursesw.dylib.6
-r-xr-xr-x 1 root nixbld 352K Jan  1  1970 libncursesw.6.dylib
lrwxr-xr-x 1 root nixbld   19 Jan  1  1970 libncursesw.dylib -> libncursesw.6.dylib
lrwxr-xr-x 1 root nixbld   15 Jan  1  1970 libpanel.dylib -> libpanelw.dylib
lrwxr-xr-x 1 root nixbld   17 Jan  1  1970 libpanel.dylib.6 -> libpanelw.dylib.6
-r-xr-xr-x 1 root nixbld  14K Jan  1  1970 libpanelw.6.dylib
lrwxr-xr-x 1 root nixbld   17 Jan  1  1970 libpanelw.dylib -> libpanelw.6.dylib
lrwxr-xr-x 1 root nixbld   17 Jan  1  1970 libtinfo.dylib -> libncursesw.dylib
lrwxr-xr-x 1 root nixbld   19 Jan  1  1970 libtinfo.dylib.6 -> libncursesw.dylib.6
lrwxr-xr-x 1 root nixbld   17 Jan  1  1970 terminfo -> ../share/terminfo
```

In [ncurses/default.nix](https://github.com/NixOS/nixpkgs/blob/d31fb808af6273afd076cc6333fd0d7f28a675de/pkgs/development/libraries/ncurses/default.nix) we have:

```nix
for dylibtype in so dll dylib; do
          if [ -e "$out/lib/lib''${library}$suffix.$dylibtype" ]; then
            ln -svf lib''${library}$suffix.$dylibtype $out/lib/lib$library$newsuffix.$dylibtype
            ln -svf lib''${library}$suffix.$dylibtype.${abiVersion} $out/lib/lib$library$newsuffix.$dylibtype.${abiVersion}
            if [ "ncurses" = "$library" ]
            then
              # make libtinfo symlinks
              ln -svf lib''${library}$suffix.$dylibtype $out/lib/libtinfo$newsuffix.$dylibtype
              ln -svf lib''${library}$suffix.$dylibtype.${abiVersion} $out/lib/libtinfo$newsuffix.$dylibtype.${abiVersion}
            fi
          fi
        done
```

Should this be now `${abiVersion}.$dylibtype` instead?

## Technical details

```sh
warning: unknown setting 'signed-binary-caches'
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
warning: unknown setting 'signed-binary-caches'
 - version: `nix-env (Nix) 2.0`
warning: unknown setting 'signed-binary-caches'
 - channels(root): `"nixpkgs-18.03pre130569.7a04c2ca296"`
warning: unknown setting 'signed-binary-caches'
 - channels(ivan): `"nixpkgs-18.03pre130932.cc4677c36ee"`
warning: unknown setting 'signed-binary-caches'
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36898
