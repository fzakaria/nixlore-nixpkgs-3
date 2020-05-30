From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-sdk references gcc
Date: Sat, 30 May 2020 16:06:56 +0000
Message-ID: <88939.c636351432@nixpkgs.nixlore.dev>
In-Reply-To: <88939@nixpkgs.nixlore.dev>
References: <88939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88939#issuecomment-636351432
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction, there still *were* rpath problems present and changing datadir to `libexec` didn't solve the problem.

```console
$ ldd result/share/mfx/samples/metrics_monitor
result/share/mfx/samples/metrics_monitor:
        linux-vdso.so.1 (0x00007ffee019b000)
        libdl.so.2 => /nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/lib/libdl.so.2 (0x00007f261d528000)
        libcttmetrics.so => not found
        libdrm.so.2 => /nix/store/d2vykd3ghm9pn2ymdiyzgfhi1m2mj3vz-libdrm-2.4.100/lib/libdrm.so.2 (0x00007f261d513000)
        libstdc++.so.6 => /nix/store/a6z7ighixg7gb6krf9k60ylgmahij63x-gcc-9.3.0-lib/lib/libstdc++.so.6 (0x00007f261d332000)
        libm.so.6 => /nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/lib/libm.so.6 (0x00007f261d1f2000)
        libgcc_s.so.1 => /nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/lib/libgcc_s.so.1 (0x00007f261d1d6000)
        libc.so.6 => /nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/lib/libc.so.6 (0x00007f261d017000)
        /nix/store/jx19wa4xlh9n4324xdl9rjnykd19mmq3-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/9hy6c2hv8lcwc6clnc1p2jf09cs5q9dp-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f261d534000)
```

There are ways to deal with this besides using `autoPatchelf`, but maybe you're right and it's easier to just remove the samples at this point. For reference, I did some quick search to see what other distros are doing:

Debian: packages the samples in a separate `tools` package [1]
Fedora: disables the samples all together [2]

It's divided, but at least we're not alone if we do remove it.

[1]: https://packages.debian.org/bullseye/amd64/libmfx-tools/filelist
[2]: https://src.fedoraproject.org/rpms/intel-mediasdk/blob/master/f/intel-mediasdk.spec
