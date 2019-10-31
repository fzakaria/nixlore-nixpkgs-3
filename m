From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: 2.0.2 -> 2.0.6
Date: Thu, 31 Oct 2019 07:41:43 +0000
Message-ID: <72342.c548250501@nixpkgs.nixlore.dev>
In-Reply-To: <72342@nixpkgs.nixlore.dev>
References: <72342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72342#issuecomment-548250501
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fd9cfc4db512f41612727a4a4fe0303fe8f67bef mentions that other packages were broken as well, but doesn't say which ones.  #41616 , which that fix is attached to, is about the `nixos.tests.gnome3` test.

I cannot build the gnome3 NixOS test with this PR.  I get this error while trying to build `gnome3.zenity`, one of its dependencies:
```
Traceback (most recent call last):
  File "/nix/store/0ri31bhv3n57pxqaky3s8sqz72yqay7s-itstool-2.0.6/bin/itstool", line 27, in <module>
    import libxml2
  File "/nix/store/gf8s6kl3v1fgqaz52qd2ffnvja9s8rjv-libxml2+py-2.9.9/lib/python2.7/site-packages/libxml2.py", line 1, in <module>
    import libxml2mod
ImportError: dynamic module does not define module export function (PyInit_libxml2mod)
make[2]: *** [Makefile:554: bg/bg.stamp] Error 1
make[2]: Leaving directory '/build/zenity-3.32.0/help'
make[1]: *** [Makefile:424: all-recursive] Error 1
make[1]: Leaving directory '/build/zenity-3.32.0'
make: *** [Makefile:365: all] Error 2
builder for '/nix/store/nixp439kx1acw8s0nxbbssky118fhc8b-zenity-3.32.0.drv' failed with exit code 2
error: build of '/nix/store/nixp439kx1acw8s0nxbbssky118fhc8b-zenity-3.32.0.drv' failed
```
I _can_ build zenity with the itstool-back-to-python2 PR #72335
