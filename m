From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Thu, 24 May 2018 16:33:33 +0000
Message-ID: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Dropbox fails to start with `libgcc_s.so.1 must be installed for pthread_cancel to work`.

```
% nix-shell -p dropbox --run dropbox                                                                                                                          [~]
dropbox: locating interpreter
dropbox: logging to /tmp/dropbox-antifreeze-YWcYzC
dropbox: initializing
dropbox: initializing python 2.7.11
dropbox: setting program path '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/dropbox'
dropbox: setting home path '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69'
dropbox: setting python path '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69:/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/python-packages-27.zip'
dropbox: python initialized
dropbox: running dropbox
dropbox: setting args
dropbox: applying overrides
dropbox: running main script
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cryptography.hazmat.bindings._constant_time.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cryptography.hazmat.bindings._openssl.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cryptography.hazmat.bindings._padding.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/psutil._psutil_linux.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/psutil._psutil_posix.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/linuxffi.pthread._linuxffi_pthread.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/linuxffi.fcntl._linuxffi_fcntl.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/linuxffi.sys.compiled._linuxffi_sys.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/tornado.speedups.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cpuid.compiled._cpuid.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/linuxffi.resolv.compiled._linuxffi_resolv.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/posixffi.libc._posixffi_libc.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/librsyncffi.compiled._librsyncffi.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtWebKit.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtCore.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtNetwork.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtGui.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtWebKitWidgets.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtWidgets.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtPrintSupport.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/PyQt5.QtDBus.so'
dropbox: locating interpreter
dropbox: logging to /tmp/dropbox-antifreeze-aLC0xX
dropbox: initializing
dropbox: initializing python 3.5.4
dropbox: setting program path '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/dropbox_py3'
dropbox: setting home path '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69'
dropbox: setting python path '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69:/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/python-packages-35.zip'
dropbox: python initialized
dropbox: running dropbox
dropbox: setting args
dropbox: applying overrides
dropbox: running main script
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cryptography.hazmat.bindings._constant_time.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cryptography.hazmat.bindings._openssl.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cryptography.hazmat.bindings._padding.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/psutil._psutil_linux.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/psutil._psutil_posix.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/linuxffi.fcntl._linuxffi_fcntl.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/linuxffi.sys.compiled._linuxffi_sys.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/tornado.speedups.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/cpuid.compiled._cpuid.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/linuxffi.resolv.compiled._linuxffi_resolv.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/posixffi.libc._posixffi_libc.cpython-35m-x86_64-linux-gnu.so'
dropbox: load fq extension '/home/mnacamura/.dropbox-dist/dropbox-lnx.x86_64-49.4.69/librsyncffi.compiled._librsyncffi.cpython-35m-x86_64-linux-gnu.so'
libgcc_s.so.1 must be installed for pthread_cancel to work
```


### Steps to reproduce

`nix-shell -p dropbox --run dropbox`


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.10, NixOS, 18.09.git.fc6d98e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre139651.6db7f92cc2a"`
 - channels(mnacamura): `"nixpkgs-18.09pre140705.090b7cc8f1b"`
 - nixpkgs: `/home/mnacamura/repos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41034
