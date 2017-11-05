From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio fails to upload
Date: Sun, 05 Nov 2017 12:08:26 +0000
Message-ID: <31136.c341968384@nixpkgs.nixlore.dev>
In-Reply-To: <31136@nixpkgs.nixlore.dev>
References: <31136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31136#issuecomment-341968384
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just got `~/.platformio/packages/tool-avrdude` and for me it doesn't depend on `libreadline.so.6`:

```
$ result/bin/platformio-chrootenv -c "ldd ~/.platformio/packages/tool-avrdude/avrdude_bin"
	linux-vdso.so.1 (0x00007ffcd0681000)
	librt.so.1 => /usr/lib/librt.so.1 (0x00007ff61185d000)
	libpthread.so.0 => /usr/lib/libpthread.so.0 (0x00007ff61163f000)
	libm.so.6 => /usr/lib/libm.so.6 (0x00007ff61132c000)
	libc.so.6 => /usr/lib/libc.so.6 (0x00007ff610f8d000)
	/lib64/ld-linux-x86-64.so.2 (0x00007ff611a65000)
```

Meaning that short-term you can probably just wipe out `~/.platformio` and reinstall.

> Can this be fixed in nix? Or is it somewhat unrealistic to provide the needed library for this prebuilt binary of avrdude?

The problem here is that `LD_LIBRARY_PATH` is overridden. This will be fixed after #31263 lands in and we switch to `NIX_LD_LIBRARY_PATH` for FHS chroot environments.
