From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify segfaults because of gdk-pixbuf
Date: Fri, 01 Feb 2019 18:59:34 +0000
Message-ID: <55048.c459830653@nixpkgs.nixlore.dev>
In-Reply-To: <55048@nixpkgs.nixlore.dev>
References: <55048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55048#issuecomment-459830653
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gdk-pixbuf is used for loading icons by GTK.
> 
> > Finally, it seems the spotify segfault could be unrelated, or at least, the strace should show it loading a 2.36 object, not failing to open locale files.
> 
> I do not think @hyperfekt choose the right segment of the strace. If there is no further output before the crash, it is probably due to output buffer not being flushed.

I'm not experienced with debugging stuff with strace, and while I don't think the problem is unflushed output, you are right that these seem to be the same issue. Note the libpixbufloader taken from 2.36.12:
```
stat("/nix/store/h7mxmd68k47xh52fskkyqi8cigfsjv0d-spotify-1.0.96.181.gf6bc1b6b-12/share/spotify/icons/spotify-linux-512.png", {st_mode=S_IFREG|0444, st_size=26124, ...}) = 0
openat(AT_FDCWD, "/nix/store/h7mxmd68k47xh52fskkyqi8cigfsjv0d-spotify-1.0.96.181.gf6bc1b6b-12/share/spotify/icons/spotify-linux-512.png", O_RDONLY) = 71
fcntl(71, F_SETFD, FD_CLOEXEC)          = 0
fstat(71, {st_mode=S_IFREG|0444, st_size=26124, ...}) = 0
read(71, "\211PNG\r\n\32\n\0\0\0\rIHDR\0\0\2\0\0\0\2\0\10\6\0\0\0\364x\324"..., 26124) = 26124
close(71)                               = 0
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/nix/store/yv5wznpjrfb21dl8121cg90qijs1whhv-gdk-pixbuf-loaders.cache", O_RDONLY) = 71
fstat(71, {st_mode=S_IFREG|0444, st_size=4488, ...}) = 0
read(71, "# GdkPixbuf Image Loader Modules"..., 1024) = 1024
read(71, "aders/libpixbufloader-icns.so\"\n\""..., 1024) = 1024
read(71, "q3wylygi-gdk-pixbuf-2.36.12/lib/"..., 1024) = 1024
read(71, " \" 100\n\" \\001\\t\" \"x  \" 100\n\"  \\0"..., 1024) = 1024
read(71, "0/2.10.0/loaders\n#\n\"/nix/store/a"..., 1024) = 392
read(71, "", 1024)                      = 0
close(71)                               = 0
stat("/nix/store/nr0wgqv4wbh9x3sll5abhr1mq3wylygi-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so", {st_mode=S_IFREG|0555, st_size=32992, ...}) = 0
openat(AT_FDCWD, "/nix/store/nr0wgqv4wbh9x3sll5abhr1mq3wylygi-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so", O_RDONLY|O_CLOEXEC) = 71
read(71, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@%\0\0\0\0\0\0"..., 832) = 832
fstat(71, {st_mode=S_IFREG|0555, st_size=32992, ...}) = 0
mmap(NULL, 2121784, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 71, 0) = 0x7f93745f2000
mprotect(0x7f93745f7000, 2097152, PROT_NONE) = 0
mmap(0x7f93747f7000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 71, 0x5000) = 0x7f93747f7000
close(71)                               = 0
mprotect(0x7f93747f7000, 4096, PROT_READ) = 0
mmap(NULL, 1052672, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f93744f1000
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
openat(AT_FDCWD, "/nix/store/rk26pyb7qan47q27qikdhhi8p7jyswq2-gdk-pixbuf-2.38.0/share/locale/en_US.UTF-8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rk26pyb7qan47q27qikdhhi8p7jyswq2-gdk-pixbuf-2.38.0/share/locale/en_US.utf8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rk26pyb7qan47q27qikdhhi8p7jyswq2-gdk-pixbuf-2.38.0/share/locale/en_US/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rk26pyb7qan47q27qikdhhi8p7jyswq2-gdk-pixbuf-2.38.0/share/locale/en.UTF-8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rk26pyb7qan47q27qikdhhi8p7jyswq2-gdk-pixbuf-2.38.0/share/locale/en.utf8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rk26pyb7qan47q27qikdhhi8p7jyswq2-gdk-pixbuf-2.38.0/share/locale/en/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
futex(0x7f93971c2f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x20} ---
+++ killed by SIGSEGV +++
```
I invite people who actually know what they're doing to do `nix-shell -p spotify` themselves and take a closer look.
 
Although I don't think that's the case, it's possible I made a mistake when trying to wrap with GAppsHook so that the path wasn't changed after all?
