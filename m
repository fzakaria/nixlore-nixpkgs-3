From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox VMs unable to open Pulseaudio device
Date: Fri, 24 Mar 2017 00:56:49 +0000
Message-ID: <24259.c288903811@nixpkgs.nixlore.dev>
In-Reply-To: <24259@nixpkgs.nixlore.dev>
References: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259#issuecomment-288903811
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what `sudo strace -f VirtualBox` shows:
```
deepfire@andromedae:~$ grep libpulse.so.0 vbox.orig.trace
[pid 16028] open("/nix/store/z8xq71fmsdam7ffnrr7fvwawbih9pdvi-libpulseaudio-10.0/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC) = 21
[pid 16085] open("/run/opengl-driver/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 16085] open("/nix/store/v774frvwjkmivr2vyfkmkkwxz298shfx-zlib-1.2.11/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 16085] open("/nix/store/inkb3db2hwix55yncxp2cdb8w4h74ay2-libxml2-2.9.4/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 16085] open("/nix/store/8cm3ky7mr164rw6kd6zr2x7h73b292d7-openssl-1.0.2k/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 16085] open("/nix/store/cl50yccp2dfl40244b7rvig4chslzfsg-curl-7.53.1/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 16085] open("/nix/store/70zskj45rhs1bamfhb5dg7vgyg4kcdl8-glibc-multi-2.25/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 16085] open("/nix/store/x677ri0l5sav9plcj6hfbp86bdazj49x-gcc-5.4.0-lib/lib64/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
[pid 16085] open("/nix/store/izxnyg94352qxa4a4783dzgnpy5cwazj-glibc-2.25/lib/libpulse.so.0", O_RDONLY|O_CLOEXEC <unfinished ...>
```
I.e., `16085` (the process that seemingly attempts the `dlopen()`) seeks `libpulse.so.0` in all the wrong places: `glibc`, `gcc`, `curl`, `openssl`, `libxml2` and `zlib` dirs, but not where it is.

Intriguingly, `16028` successfully finds `libpulse.so.0`.
