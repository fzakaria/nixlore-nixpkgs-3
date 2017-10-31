From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I'm having problems starting dropbox
Date: Tue, 31 Oct 2017 21:46:00 +0000
Message-ID: <31060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31060
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Starting dropbox states that it's not responding, but the process is running. No icon is shown in the tray. Starting as sudo begins a new "dropbox installation" as expected. Removing `~/Dropbox` and `~/.dropbox` has no effect. Below is the output after I replaced the `dropbox` package with `dropbox-cli` in order to get some more information. Nothing is logged to journal or `~/.dropbox/logs`

```
~ ❯❯❯ dropbox start
Starting Dropbox...dropbox: locating interpreter
dropbox: logging to /tmp/dropbox-antifreeze-4D7BTP
dropbox: initializing
dropbox: running python 2.7.11
dropbox: setting program path '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/dropbox'
dropbox: setting home path '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox'
dropbox: setting python path '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox:/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/python-packages-27.zip'
dropbox: python initialized
dropbox: running dropbox
dropbox: setting args
dropbox: applying overrides
dropbox: running main script
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/cryptography.hazmat.bindings._constant_time.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/cryptography.hazmat.bindings._openssl.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/cryptography.hazmat.bindings._padding.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/psutil._psutil_linux.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/psutil._psutil_posix.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/linuxffi.pthread._linuxffi_pthread.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/tornado.speedups.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/cpuid.compiled._cpuid.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/linuxffi.resolv.compiled._linuxffi_resolv.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/posixffi.libc._posixffi_libc.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/librsyncffi.compiled._librsyncffi.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/linuxffi.sys.compiled._linuxffi_sys.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtWebKit.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtCore.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtNetwork.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtGui.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtWebKitWidgets.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtWidgets.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtPrintSupport.so'
dropbox: load fq extension '/nix/store/bprm2km38wqc0c2q178fxvgjc9vc4afc-dropbox-37.4.29/opt/dropbox/PyQt5.QtDBus.so'
Dropbox isn't responding!
Done!
~ ❯❯❯ dropbox status
Dropbox isn't responding!
~ ❯❯❯ dropbox running
~ ❯❯❯ echo $?                                                  ⏎
1
~ ❯❯❯ dropbox stop
Dropbox isn't responding!
~ ❯❯❯ dropbox start
Dropbox isn't responding!
Dropbox is already running!
```

### Steps to reproduce
Unknown. I'm not sure how long it's been like this. It's running fine on another computer also running an updates version of NixOS with the same DE and other software.

## Technical details

* System: 17.09.1915.a31cc11ca7 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1915.a31cc11ca7
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31060
