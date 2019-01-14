From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: findutils locate is installed by default
Date: Mon, 14 Jan 2019 05:08:10 +0000
Message-ID: <53925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53925
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `locate`/`updatedb` and just noticed that these come from `findutils` and not from `mlocate`.
It either should not be a part of default installation or should be replaced by `mlocate` which is more secure.
The issue is that running `updatedb` as root leaks private paths to the world:
```
$ ls /root
ls: cannot open directory '/root': Permission denied
$ locate -r ^/root/
/root/.android
/root/.android/adbkey
/root/.android/adbkey.pub
/root/.bash_history
/root/.cache
/root/.cache/fontconfig
...
```

---

In [Debian], `locate` is not a part of `findutils` (it's moved to it's own package).
[Fedora], [Gentoo], and [Arch] don't even build `locate` from `findutils`.

[Debian]: https://packages.debian.org/source/stretch/findutils
[Fedora]: https://src.fedoraproject.org/rpms/findutils/blob/a6f38a9e3d68e089c61ffea3c3e8001e9b4facfe/f/findutils.spec#_14
[Gentoo]: https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-apps/findutils/findutils-4.6.0-r1.ebuild?id=c23d497c3fbdadf86cdc785f5806a36116101e5e#n30
[Arch]: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/findutils&id=18e2356820503724ddabe16e3142d8ad4a33ad17#n29

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53925
