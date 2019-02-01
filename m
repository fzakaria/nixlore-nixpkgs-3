From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 01 Feb 2019 16:48:33 +0000
Message-ID: <54278.c459787925@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-459787925
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea, I know I'm currently being bitten left and right by this, when doing anything on 18.09 which then uses gdk-pixbuf. The crashes aren't necessarily at start.

google-chrome-beta (on plasma, not in a clean environment) will crash *sometimes* in the open/save dialog (haven't straced it), but will crash reproducibly here on the print dialog. (Makes sense, a gtk-based thing.)

```
1216496 16945 openat(AT_FDCWD, "/run/current-system/sw/share/themes/Greybird/gtk-3.0/assets/bullet-symbolic.symbolic.png", O_RDONLY) = 157
1216497 16945 fstat(157, {st_mode=S_IFREG|0444, st_size=147, ...}) = 0
1216498 16945 read(157, "\211PNG\r\n\32\n\0\0\0\rIHDR\0\0\0\16\0\0\0\16\10\6\0\0\0\37H-"..., 65536) = 147
1216499 16945 read(157, "", 65536)              = 0
1216500 16945 stat("/nix/store/fb65ghs5231v5qwjybyd7hx8d1q3bbhl-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so", {st_mode=S_IFREG|0555, st_size=32992, ...}) = 0
1216501 16945 openat(AT_FDCWD, "/nix/store/fb65ghs5231v5qwjybyd7hx8d1q3bbhl-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so", O_RDONLY|O_CLOEXEC) = 223
1216502 16945 read(223, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@%\0\0\0\0\0\0"..., 832) = 832
1216503 16945 fstat(223, {st_mode=S_IFREG|0555, st_size=32992, ...}) = 0
1216504 16945 mmap(NULL, 2121784, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 223, 0) = 0x7f8d921b3000
1216505 16945 mprotect(0x7f8d921b8000, 2097152, PROT_NONE) = 0
1216506 16945 mmap(0x7f8d923b8000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 223, 0x5000) = 0x7f8d923b8000
1216507 16945 close(223)                        = 0
1216508 16945 mprotect(0x7f8d923b8000, 4096, PROT_READ) = 0
1216509 16945 --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
```

qemu, e.g. starting a build-vm on 18.09 from an unstable checkout, will crash when opening a menu, still on the same plasma machines. This is fixed using wrapGAppsHook.

These are not exhaustive, and I have made a [small list](https://gist.github.com/samueldr/a91b8b32b2eb5f1e3c049185758e99d3) of the intersection of the "using gdk_pixbuf" and "not wrapped" package set. I don't know what to do about it though... (The list obviously has false positives in.)

Finally, it seems the spotify segfault *could* be unrelated, or at least, the strace should show it loading a 2.36 object, not failing to open locale files.

I probably should figure out an automated reproducible test case to validate or invalidate the issue.
