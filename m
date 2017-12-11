From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes some time after syncing files
Date: Mon, 11 Dec 2017 15:23:45 +0000
Message-ID: <31929.c350755960@nixpkgs.nixlore.dev>
In-Reply-To: <31929@nixpkgs.nixlore.dev>
References: <31929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31929#issuecomment-350755960
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same/similar? I'll include some of my log. Looks like it's trying to download its own versions of dependencies. I nuked the `~/.dropbox` and `~/.dropbox-dist` right before this, to see if I could reset it. No luck.

```
Dec 10 16:41:08 ananke dropbox[15698]: Please visit XXXXXXX to link this device.
Dec 10 16:41:09 ananke dropbox[15698]: This computer is now linked to Dropbox. Welcome Christopher
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: locating interpreter
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: logging to /tmp/dropbox-antifreeze-hEryEx
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: initializing
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: running python 2.7.11
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: setting program path '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/dropbox'
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: setting home path '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46'
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: setting python path '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46:/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/python-packages-27.zip'
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: python initialized
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: running dropbox
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: setting args
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: applying overrides
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: running main script
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/cryptography.hazmat.bindings._constant_time.so'
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/cryptography.hazmat.bindings._openssl.so'
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/cryptography.hazmat.bindings._padding.so'
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/psutil._psutil_linux.so'
Dec 10 16:41:30 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/psutil._psutil_posix.so'
Dec 10 16:41:31 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/linuxffi.pthread._linuxffi_pthread.so'
Dec 10 16:41:31 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/tornado.speedups.so'
Dec 10 16:41:31 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/cpuid.compiled._cpuid.so'
Dec 10 16:41:31 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/linuxffi.resolv.compiled._linuxffi_resolv.so'
Dec 10 16:41:31 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/posixffi.libc._posixffi_libc.so'
Dec 10 16:41:31 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/librsyncffi.compiled._librsyncffi.so'
Dec 10 16:41:31 ananke dropbox[15698]: dropbox: load fq extension '/tmp/.dropbox-dist-new-w1MLg7/.dropbox-dist/dropbox-lnx.x86_64-40.4.46/linuxffi.sys.compiled._linuxffi_sys.so'
Dec 10 16:41:33 ananke dropbox[15698]: /bin/sh: /home/league/.dropbox-dist/dropboxd: No such file or directory
Dec 10 16:41:33 ananke systemd[1]: dropbox.service: Main process exited, code=exited, status=1/FAILURE
Dec 10 16:41:33 ananke systemd[1]: dropbox.service: Unit entered failed state.
Dec 10 16:41:33 ananke systemd[1]: dropbox.service: Failed with result 'exit-code'.
```
