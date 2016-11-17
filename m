From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs24Macport (emacs-24.5-mac-5.15) is missing autoconf and automake on OS X
Date: Thu, 17 Nov 2016 00:21:08 +0000
Message-ID: <20488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20488
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The emacs24Macport package is not building on OS X with the following error. Apparently, it's missing automake and autoconf:
```
installing ‘emacs-24.5-mac-5.15’
these derivations will be built:
  /nix/store/x92ajxzgm7nyk7w91l4jp02gpmvhimwn-emacs-24.5-mac-5.15.drv
building path(s) ‘/nix/store/iq09al41zrf25h24n585jmgdhx7ar96q-emacs-24.5-mac-5.15’
unpacking sources
unpacking source archive /nix/store/0bh516sw22n0847mrlwk62hqzvr2ixmb-emacs-24.5.tar.xz
source root is emacs-24.5
setting SOURCE_DATE_EPOCH to timestamp 1449979670 of file emacs-24.5/NEWS-mac
patching sources
patching file Makefile.in
patching file configure.ac
patching file doc/emacs/Makefile.in
patching file doc/emacs/emacs.texi
patching file doc/emacs/macport.texi
patching file doc/emacs/xresources.texi
patching file doc/lispref/Makefile.in
patching file doc/lispref/display.texi
patching file doc/lispref/frames.texi
patching file lib-src/emacsclient.c
patching file lib-src/makefile.w32-in
patching file lisp/cus-edit.el
patching file lisp/cus-start.el
patching file lisp/disp-table.el
patching file lisp/doc-view.el
patching file lisp/erc/erc.el
patching file lisp/faces.el
patching file lisp/frame.el
patching file lisp/info.el
patching file lisp/international/mule-cmds.el
patching file lisp/loadup.el
patching file lisp/mail/emacsbug.el
patching file lisp/menu-bar.el
patching file lisp/mwheel.el
patching file lisp/net/eww.el
patching file lisp/org/org-protocol.el
patching file lisp/server.el
patching file lisp/simple.el
patching file lisp/startup.el
patching file lisp/term/common-win.el
patching file lisp/tool-bar.el
patching file lisp/version.el
patching file src/Makefile.in
patching file src/alloc.c
patching file src/atimer.c
patching file src/callproc.c
patching file src/character.h
patching file src/coding.c
patching file src/composite.c
patching file src/conf_post.h
patching file src/deps.mk
patching file src/dispextern.h
patching file src/dispnew.c
patching file src/emacs.c
patching file src/fileio.c
patching file src/fns.c
patching file src/font.c
patching file src/font.h
patching file src/fontset.c
patching file src/frame.c
patching file src/frame.h
patching file src/fringe.c
patching file src/image.c
patching file src/keyboard.c
patching file src/keyboard.h
patching file src/lisp.h
patching file src/lisp.mk
patching file src/lread.c
patching file src/macfont.h
patching file src/macfont.m
patching file src/menu.c
patching file src/menu.h
patching file src/process.c
patching file src/puresize.h
patching file src/sound.c
patching file src/term.c
patching file src/termcap.c
patching file src/termhooks.h
patching file src/terminal.c
patching file src/tparam.c
patching file src/unexmacosx.c
patching file src/window.h
patching file src/xdisp.c
patching file src/xfaces.c
patching file src/xgselect.c
patching file aclocal.m4
patching file lib/Makefile.in
patching file src/config.in
patching file configure
patching file src/stamp-h.in
configuring
Checking whether you have the necessary tools...
(Read INSTALL.REPO for more details on building Emacs)

Checking for autoconf (need at least version 2.65)...
missing
Checking for automake (need at least version 1.11)...
missing

Building Emacs from the repository requires the following specialized programs:
autoconf (minimum version 2.65)
automake (minimum version 1.11)

Your system seems to be missing the following tool(s):
autoconf (missing)
automake (missing)

If you think you have the required tools, please add them to your PATH
and re-run this script.

Otherwise, please try installing them.
On systems using rpm and yum, try: "yum install PACKAGE"
On systems using dpkg and apt, try: "apt-get install PACKAGE"
Then re-run this script.

If you do not have permission to do this, or if the version provided
by your system is too old, it is normally straightforward to build
these packages from source.  You can find the sources at:

ftp://ftp.gnu.org/gnu/PACKAGE/

Download the package (make sure you get at least the minimum version
listed above), extract it using tar, then run configure, make,
make install.  Add the installation directory to your PATH and re-run
this script.

If you know that the required versions are in your PATH, but this
script has made an error, then you can simply run

autoreconf -i -I m4

instead of this script.

Please report any problems with this script to bug-gnu-emacs@gnu.org .
builder for ‘/nix/store/x92ajxzgm7nyk7w91l4jp02gpmvhimwn-emacs-24.5-mac-5.15.drv’ failed with exit code 1
error: build of ‘/nix/store/x92ajxzgm7nyk7w91l4jp02gpmvhimwn-emacs-24.5-mac-5.15.drv’ failed
```
### Steps to reproduce

`nix-env -f "<nixpkgs>" -iA emacs24Macport`

## Technical details

* System: OS X 10.11.6
* Nix version: nix-env (Nix) 1.11.2
* Nixpkgs version: 17.03pre95548.8ef3eae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20488
