From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quodlibet does not ship translation (L10n, I18n)
Date: Thu, 29 Mar 2018 08:44:13 +0000
Message-ID: <38030.c377166350@nixpkgs.nixlore.dev>
In-Reply-To: <38030@nixpkgs.nixlore.dev>
References: <38030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38030#issuecomment-377166350
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The locale files are there, though they only seem to be picked up in the wrong directory:

```ShellSession
$ strace env LANG=tr result/bin/quodlibet 2>&1 | grep locale
open("/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
open("/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/84h2zni7h805k0i1ys2bba3dsp1cqnhh-glibc-2.26-131/share/locale/locale.alias", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/84h2zni7h805k0i1ys2bba3dsp1cqnhh-glibc-2.26-131/lib/locale/tr/LC_IDENTIFICATION", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/84h2zni7h805k0i1ys2bba3dsp1cqnhh-glibc-2.26-131/share/locale/locale.alias", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/84h2zni7h805k0i1ys2bba3dsp1cqnhh-glibc-2.26-131/lib/locale/tr/LC_IDENTIFICATION", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/_locale", 0x7fff29858340) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/_locale.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/_localemodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/_locale.py", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/_locale.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/plat-linux2/_locale", 0x7fff29858340) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/plat-linux2/_locale.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/plat-linux2/_localemodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/plat-linux2/_locale.py", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/plat-linux2/_locale.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-tk/_locale", 0x7fff29858340) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-tk/_locale.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-tk/_localemodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-tk/_locale.py", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-tk/_locale.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-dynload/_locale", 0x7fff29858340) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-dynload/_locale.so", O_RDONLY) = 5
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/lib-dynload/_locale.so", O_RDONLY|O_CLOEXEC) = 6
open("/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/84h2zni7h805k0i1ys2bba3dsp1cqnhh-glibc-2.26-131/share/locale/locale.alias", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/84h2zni7h805k0i1ys2bba3dsp1cqnhh-glibc-2.26-131/lib/locale/tr/LC_CTYPE", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/lib/python2.7/site-packages/quodlibet/util/locale", 0x7fff29857f40) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/lib/python2.7/site-packages/quodlibet/util/locale.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/lib/python2.7/site-packages/quodlibet/util/localemodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/lib/python2.7/site-packages/quodlibet/util/locale.py", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/lib/python2.7/site-packages/quodlibet/util/locale.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/bin/locale", 0x7fff29857f40) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/bin/locale.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/bin/localemodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/bin/locale.py", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/bin/locale.pyc", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/locale", 0x7fff29857f40) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/locale.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/localemodule.so", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/locale.py", O_RDONLY) = 7
openat(AT_FDCWD, "/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/lib/python2.7/locale.pyc", O_RDONLY) = 8
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr.ISO8859-9/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr/LC_MESSAGES/messages.mo", 0x7fff298571a0) = -1 ENOENT (No such file or directory)
open("/nix/store/84h2zni7h805k0i1ys2bba3dsp1cqnhh-glibc-2.26-131/lib/locale/tr/LC_IDENTIFICATION", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/lib/python2.7/site-packages/build/share/locale", 0x7fff2985a060) = -1 ENOENT (No such file or directory)
stat("/nix/store/31hxh9vxfscgqhv3rzyyj2adj4av0861-quodlibet-3.9.1/lib/python2.7/site-packages/build/share/locale", 0x7fff29859e70) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR.ISO8859-9/LC_MESSAGES/quodlibet.mo", 0x7fff29859a90) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr_TR/LC_MESSAGES/quodlibet.mo", 0x7fff29859a90) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr.ISO8859-9/LC_MESSAGES/quodlibet.mo", 0x7fff29859a90) = -1 ENOENT (No such file or directory)
stat("/nix/store/mqwnygh4nb8hdvj3sr9vr092kn39xhpm-python-2.7.14/share/locale/tr/LC_MESSAGES/quodlibet.mo", 0x7fff29859a90) = -1 ENOENT (No such file or directory)
	Using the fallback 'C' locale.
openat(AT_FDCWD, "/usr/share/locale/locale.alias", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/locale.alias", O_RDONLY) = 3
openat(AT_FDCWD, "/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/locale.dir", O_RDONLY) = 3
access("/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/C/XLC_LOCALE", R_OK) = 0
openat(AT_FDCWD, "/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/C/XLC_LOCALE", O_RDONLY) = 3
openat(AT_FDCWD, "/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/locale.alias", O_RDONLY) = 3
openat(AT_FDCWD, "/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/locale.dir", O_RDONLY) = 3
access("/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/C/XLC_LOCALE", R_OK) = 0
openat(AT_FDCWD, "/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/share/X11/locale/C/XLC_LOCALE", O_RDONLY) = 3
read(18, " locale,\n        however, they m"..., 16384) = 16384
```

Perhaps the source code needs to be patched.
