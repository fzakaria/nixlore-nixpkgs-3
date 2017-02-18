From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kbuild incompatible with "nix-shell -p qt5.full"
Date: Sat, 18 Feb 2017 15:55:13 +0000
Message-ID: <22945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22945
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to setup a development environment for Linux using nix-shell. In particular, I'd like to be able to run "make xconfig". The problem is how the Linux kbuild system finds 'moc'.

In ```<linux>/scripts/kconfig/Makefile```:
```
	if pkg-config --exists Qt5Core; then \
	    cflags="-std=c++11 -fPIC `pkg-config --cflags Qt5Core Qt5Gui Qt5Widgets`"; \
	    libs=`pkg-config --libs Qt5Core Qt5Gui Qt5Widgets`; \
	    moc=`pkg-config --variable=host_bins Qt5Core`/moc; \
```
So we see that 'moc' is found by running ```pkg-config --variable=host_bins Qt5Core```. But that fails:
```
$ nix-shell -p qt5.full -p pkgconfig --run "pkg-config --variable=host_bins Qt5Core"
/nix/store/7bqgvpwg2jkiwrlzw65w8664a5084j80-qtbase-5.6.1-1/bin
$ ls -l /nix/store/7bqgvpwg2jkiwrlzw65w8664a5084j80-qtbase-5.6.1-1/bin
ls: cannot access '/nix/store/7bqgvpwg2jkiwrlzw65w8664a5084j80-qtbase-5.6.1-1/bin': No such file or directory
```
Is this a (slightly) bad assumption in Linux kbuild or a bug in Nix qt5 packaging?

### Steps to reproduce
```
$ cd $linux_src
$ nix-shell -p gnumake -p ncurses -p pkgconfig -p bc -p qt5.full --run "export hardeningDisable=all; make xconfig"
  MOC     scripts/kconfig/qconf.moc
/bin/sh: /nix/store/7bqgvpwg2jkiwrlzw65w8664a5084j80-qtbase-5.6.1-1/bin/moc: No such file or directory
make[1]: *** [scripts/kconfig/Makefile:291: scripts/kconfig/qconf.moc] Error 127
make: *** [Makefile:546: xconfig] Error 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22945
