From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't login with dropbox-cli
Date: Tue, 14 Nov 2017 17:46:18 +0000
Message-ID: <31667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31667
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using DWM and I have the Dropbox Icon in my traybar. When I click on it to sign in, nothing happens. I have set the default browser, but the login page didn't appear.
After I installed dropbox ( `nix-env -iA dropbox-cli` ) with a version before https://github.com/NixOS/nixpkgs/commit/a02123d3fbec47cbb322136544e14880d0619bb9 , I could log in. After logging in, I can use the newest version of dropbox without any other issues beside an error message while executing `dropbox start`, see the following output:

```
Starting Dropbox...dropbox: locating interpreter
dropbox: logging to /tmp/dropbox-antifreeze-1J9tyb
dropbox: initializing
dropbox: running python 2.7.11
dropbox: setting program path '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/dropbox'
dropbox: setting home path '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27'
dropbox: setting python path '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27:/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/python-packages-27.zip'
dropbox: python initialized
dropbox: running dropbox
dropbox: setting args
dropbox: applying overrides
dropbox: running main script
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cryptography.hazmat.bindings._constant_time.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cryptography.hazmat.bindings._openssl.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cryptography.hazmat.bindings._padding.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/psutil._psutil_linux.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/psutil._psutil_posix.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/linuxffi.pthread._linuxffi_pthread.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/tornado.speedups.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/cpuid.compiled._cpuid.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/linuxffi.resolv.compiled._linuxffi_resolv.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/posixffi.libc._posixffi_libc.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/librsyncffi.compiled._librsyncffi.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/linuxffi.sys.compiled._linuxffi_sys.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtWebKit.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtCore.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtNetwork.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtGui.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtWebKitWidgets.so'
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtWidgets.so'
Dropbox isn't running!
Done!
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtPrintSupport.so'
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
dropbox: load fq extension '/home/tobias/.dropbox-dist/dropbox-lnx.x86_64-38.4.27/PyQt5.QtDBus.so'
```

### Steps to reproduce

Install `dropbox-cli` and try to login.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 17.09.2055.c19136c4c9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2055.c19136c4c9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31667
