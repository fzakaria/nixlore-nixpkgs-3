From: "xyzz" <xyzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance-gtk3 crashes under wayland: invalid cast from 'GdkWaylandDisplay' to 'GdkX11Display'
Date: Wed, 28 Oct 2020 08:47:46 +0000
Message-ID: <67697.c717787702@nixpkgs.nixlore.dev>
In-Reply-To: <67697@nixpkgs.nixlore.dev>
References: <67697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67697#issuecomment-717787702
X-GitHub-Login: xyzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: start lxappearance with `GDK_BACKEND=x11 lxappearance`

in my case (void linux), `dpy->lock_fns` is garbage when `XInternAtom` tries to call `LockDisplay(dpy);`:

```
Thread 1 "lxappearance" received signal SIGSEGV, Segmentation fault.
0x00007ffff744e95c in XInternAtom (dpy=0x555555585810, name=0x55555555e39b "_LXSESSION", onlyIfExists=1) at IntAtom.c:174
174	IntAtom.c: No such file or directory.
(gdb) p dpy->lock_fns
$1 = (struct _XLockPtrs *) 0x21
```

similar issue in firefox: https://bugzilla.mozilla.org/show_bug.cgi?id=1234026
