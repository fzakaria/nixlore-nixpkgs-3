From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gobject-introspection-1.52.1: cairo-1.0.typelib contains non-absolute path
Date: Sat, 20 Jan 2018 13:39:06 +0000
Message-ID: <34080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34080
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The typelib for cairo contains a non-absolute path:
```
$ strings /nix/store/*-gobject-introspection-1.52.1/lib/girepository-1.0/cairo-1.0.typelib | grep lib
libcairo-gobject.so.2
```
This means that the resulting call to `dlopen("libcairo-gobject.so.2")` will need a correctly set up `$LD_LIBRARY_PATH` to succeed. This in turn causes #14164.

Other typelibs contain absolute paths into the nix store (tested with the other typelib files from gobject-introspection and with pango 1.40.11).

## Possible way to test this

```
$ unset LD_LIBRARY_PATH
$ Xephyr :1 &
$ cat $(which awesome) | sed -e 's/LD_LIBRARY_PATH/FOOO/g' | DISPLAY=:1 bash -
```
The above fails with `Failed to load shared library 'libcairo-gobject.so.2' referenced by the typelib: libcairo-gobject.so.2: cannot open shared object file: No such file or directory`. Awesome still tries to continue, but lots of stuff errors out.

## Technical details

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the results.

Sorry, but (a) I don't think this is necessary and (b) I cannot copy&paste from the VM and so this is quite non-trivial for me to provide. But it's x86_64-linux, NixOS 17.09.2799....

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34080
