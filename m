From: "timjb" <timjb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle/jEdit segmentation fault on start
Date: Thu, 21 Feb 2019 12:14:12 +0000
Message-ID: <56145.c465977883@nixpkgs.nixlore.dev>
In-Reply-To: <56145@nixpkgs.nixlore.dev>
References: <56145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56145#issuecomment-465977883
X-GitHub-Login: timjb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running
```bash
$ strace -f -s 1000 -o prog.log isabelle jedit
```
I get
```
[...]
29302 openat(AT_FDCWD, "/nix/store/pmr1nba1x10fhnz7q7c75k9x6q6ccm5r-librsvg-2.42.4/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache", O_RDONLY) = 203
29302 fstat(203, {st_mode=S_IFREG|0444, st_size=4487, ...}) = 0
29302 read(203, "# GdkPixbuf Image Loader Modules file\n# Automatically generated file, do not edit\n# Created by gdk-pixbuf-query-loaders from gdk-pixbuf-2.36.12\n#\n# LoaderDir = /nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders\n#\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-ani.so\"\n\"ani\" 4 \"gdk-pixbuf\" \"Windows animated cursor\" \"LGPL\"\n\"application/x-navi-animation\" \"\"\n\"ani\" \"\"\n\"RIFF    ACON\" \"    xxxx    \" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-bmp.so\"\n\"bmp\" 5 \"gdk-pixbuf\" \"BMP\" \"LGPL\"\n\"image/bmp\" \"image/x-bmp\" \"image/x-MS-bmp\" \"\"\n\"bmp\" \"\"\n\"BM\" \"\" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-gif.so\"\n\"gif\" 4 \"gdk-pixbuf\" \"GIF\" \"LGPL\"\n\"image/gif\" \"\"\n\"gif\" \"\"\n\"GIF8\" \"\" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/"..., 1024) = 1024
29302 read(203, "aders/libpixbufloader-icns.so\"\n\"icns\" 4 \"gdk-pixbuf\" \"MacOS X icon\" \"GPL\"\n\"image/x-icns\" \"\"\n\"icns\" \"\"\n\"icns\" \"\" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-ico.so\"\n\"ico\" 5 \"gdk-pixbuf\" \"Windows icon\" \"LGPL\"\n\"image/x-icon\" \"image/x-ico\" \"image/x-win-bitmap\" \"image/vnd.microsoft.icon\" \"application/ico\" \"image/ico\" \"image/icon\" \"text/ico\" \"\"\n\"ico\" \"cur\" \"\"\n\"  \\001   \" \"zz znz\" 100\n\"  \\002   \" \"zz znz\" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-jasper.so\"\n\"jpeg2000\" 4 \"gdk-pixbuf\" \"JPEG 2000\" \"LGPL\"\n\"image/jp2\" \"image/jpeg2000\" \"image/jpx\" \"\"\n\"jp2\" \"jpc\" \"jpx\" \"j2k\" \"jpf\" \"\"\n\"    jP\" \"!!!!  \" 100\n\"\\377O\\377Q\" \"\" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-jpeg.so\"\n\"jpeg\" 5 \"gdk-pixbuf\" \"JPEG\" \"LGPL\"\n\"image/jpeg\" \"\"\n\"jpeg\" \"jpe\" \"jpg\" \"\"\n\"\\377\\330\" \"\" 100\n\n\"/nix/store/"..., 1024) = 1024
29302 read(203, "bbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so\"\n\"png\" 5 \"gdk-pixbuf\" \"PNG\" \"LGPL\"\n\"image/png\" \"\"\n\"png\" \"\"\n\"\\211PNG\\r\\n\\032\\n\" \"\" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-pnm.so\"\n\"pnm\" 4 \"gdk-pixbuf\" \"PNM/PBM/PGM/PPM\" \"LGPL\"\n\"image/x-portable-anymap\" \"image/x-portable-bitmap\" \"image/x-portable-graymap\" \"image/x-portable-pixmap\" \"\"\n\"pnm\" \"pbm\" \"pgm\" \"ppm\" \"\"\n\"P1\" \"\" 100\n\"P2\" \"\" 100\n\"P3\" \"\" 100\n\"P4\" \"\" 100\n\"P5\" \"\" 100\n\"P6\" \"\" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-qtif.so\"\n\"qtif\" 4 \"gdk-pixbuf\" \"QuickTime\" \"LGPL\"\n\"image/x-quicktime\" \"image/qtif\" \"\"\n\"qtif\" \"qif\" \"\"\n\"abcdidsc\" \"xxxx    \" 100\n\"abcdidat\" \"xxxx    \" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-tga.so\"\n\"tga\" 4 \"gdk-pixbuf\" \"Targa\" \"LGPL\"\n\"image/x-tga\" \"\"\n\"tga\" \"t"..., 1024) = 1024
29302 read(203, " \" 100\n\" \\001\\t\" \"x  \" 100\n\"  \\002\" \"xz \" 99\n\"  \\003\" \"xz \" 100\n\"  \\n\" \"xz \" 100\n\"  \\v\" \"xz \" 100\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-tiff.so\"\n\"tiff\" 5 \"gdk-pixbuf\" \"TIFF\" \"LGPL\"\n\"image/tiff\" \"\"\n\"tiff\" \"tif\" \"\"\n\"MM *\" \"  z \" 100\n\"II* \" \"   z\" 100\n\"II* \\020   CR\\002 \" \"   z zzz   z\" 0\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xbm.so\"\n\"xbm\" 4 \"gdk-pixbuf\" \"XBM\" \"LGPL\"\n\"image/x-xbitmap\" \"\"\n\"xbm\" \"\"\n\"#define \" \"\" 100\n\"/*\" \"\" 50\n\n\"/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-xpm.so\"\n\"xpm\" 4 \"gdk-pixbuf\" \"XPM\" \"LGPL\"\n\"image/x-xpixmap\" \"\"\n\"xpm\" \"\"\n\"/* XPM */\" \"\" 100\n\n# GdkPixbuf Image Loader Modules file\n# Automatically generated file, do not edit\n# Created by gdk-pixbuf-query-loaders from gdk-pixbuf-2.36.12\n#\n# LoaderDir = /nix/store/pmr1nba1x10fhnz7q7c75k9x6q6ccm5r-librsvg-2"..., 1024) = 1024
29302 read(203, "/2.10.0/loaders\n#\n\"/nix/store/pmr1nba1x10fhnz7q7c75k9x6q6ccm5r-librsvg-2.42.4/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so\"\n\"svg\" 6 \"gdk-pixbuf\" \"Scalable Vector Graphics\" \"LGPL\"\n\"image/svg+xml\" \"image/svg\" \"image/svg-xml\" \"image/vnd.adobe.svg+xml\" \"text/xml-svg\" \"image/svg+xml-compressed\" \"\"\n\"svg\" \"svgz\" \"svg.gz\" \"\"\n\" <svg\" \"*    \" 100\n\" <!DOCTYPE svg\" \"*             \" 100\n\n\n", 1024) = 391
29302 read(203, "", 1024)               = 0
29302 close(203)                        = 0
29302 stat("/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so", {st_mode=S_IFREG|0555, st_size=32992, ...}) = 0
29302 openat(AT_FDCWD, "/nix/store/wlyz5v3q2rv2wagrzv5qnvppbbzq30a4-gdk-pixbuf-2.36.12/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-png.so", O_RDONLY|O_CLOEXEC) = 203
29302 read(203, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0@%\0\0\0\0\0\0@\0\0\0\0\0\0\0\340y\0\0\0\0\0\0\0\0\0\0@\08\0\7\0@\0\34\0\33\0\1\0\0\0\5\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\364O\0\0\0\0\0\0\364O\0\0\0\0\0\0\0\0 \0\0\0\0\0\1\0\0\0\6\0\0\0\260Z\0\0\0\0\0\0\260Z \0\0\0\0\0\260Z \0\0\0\0\0\200\5\0\0\0\0\0\0\210\5\0\0\0\0\0\0\0\0 \0\0\0\0\0\2\0\0\0\6\0\0\0\360Z\0\0\0\0\0\0\360Z \0\0\0\0\0\360Z \0\0\0\0\0p\2\0\0\0\0\0\0p\2\0\0\0\0\0\0\10\0\0\0\0\0\0\0P\345td\4\0\0\0hJ\0\0\0\0\0\0hJ\0\0\0\0\0\0hJ\0\0\0\0\0\0\314\0\0\0\0\0\0\0\314\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0Q\345td\6\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\20\0\0\0\0\0\0\0R\345td\4\0\0\0\260Z\0\0\0\0\0\0\260Z \0\0\0\0\0\260Z \0\0\0\0\0P\5\0\0\0\0\0\0P\5\0\0\0\0\0\0\1\0\0\0\0\0\0\0\200\25\4e\0(\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\10\0\0\0\0\0\0\0\247\0\0\0X\0\0\0\0\0\0\0\20\0\0\0\0\0\0\0\0\0\0\0W\0\0\0\0\0\0\09\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0!\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0004\0\0\0\25\0\0\0\37\0\0\0\5\0\0\0\0\0\0\0G\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0)\0\0\0\0\0\0\0C\0\0\0\0\0\0\0N\0\0\0\27\0\0\0\24\0\0\0M\0\0\0B\0\0\0>\0\0\0\0\0\0\0006\0\0\0\0\0\0\0005\0\0\0S\0\0\0\0\0\0\0 \0\0\0\2\0\0\0\0\0\0\0#\0\0\0O\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0(\0\0\0\0\0\0\0D\0\0\0&\0\0\0\n\0\0\0\v\0\0\0\0\0\0\0\0\0\0\0U\0\0\0\0\0\0\0\17\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\"\0\0\0\0\0\0\0\0\0\0\0007\0\0\0\0\0\0\0H\0\0\0<\0\0\0\0\0\0\0\0\0\0\0=\0\0\0;\0\0\0-\0\0\0?\0\0\0@\0\0\0\0\0\0\0\0\0\0\0L\0\0\0\0\0\0\0\16\0\0\0\3\0\0\0\0\0\0\0\0\0\0\0", 832) = 832
29302 fstat(203, {st_mode=S_IFREG|0555, st_size=32992, ...}) = 0
29302 mmap(NULL, 2121784, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 203, 0) = 0x7fd74824a000
29302 mprotect(0x7fd74824f000, 2097152, PROT_NONE) = 0
29302 mmap(0x7fd74844f000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 203, 0x5000) = 0x7fd74844f000
29302 close(203)                        = 0
29302 mprotect(0x7fd74844f000, 4096, PROT_READ) = 0
29302 lseek(197, 0, SEEK_SET)           = 0
29302 read(197, "\211PNG\r\n\32\n\0\0\0\rIHDR\0\0\0\7\0\0\0\6\10\6\0\0\0\17\16\204v\0\0\0JIDATx\1c \10\244\345\344|\244\25\24\337I\313+\374\227QPx+-/\357\r\227\4\t\250hj\377W\327\321\373\257\242\251\365_F^\341\r\232\244\26DRC\33U\22d\f\3048\5\260\204\214\274\274\27A\267\0\0004\7\30^\311|\260\365\0\0\0\0IEND\256B`\202", 4096) = 131
29302 futex(0x7fd7932acf78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
29302 openat(AT_FDCWD, "/nix/store/vyibwikjzxwr2l19xhz3b5zmrj73d8sw-gdk-pixbuf-2.38.0/share/locale/en_US.UTF-8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
29302 openat(AT_FDCWD, "/nix/store/vyibwikjzxwr2l19xhz3b5zmrj73d8sw-gdk-pixbuf-2.38.0/share/locale/en_US.utf8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
29302 openat(AT_FDCWD, "/nix/store/vyibwikjzxwr2l19xhz3b5zmrj73d8sw-gdk-pixbuf-2.38.0/share/locale/en_US/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
29302 openat(AT_FDCWD, "/nix/store/vyibwikjzxwr2l19xhz3b5zmrj73d8sw-gdk-pixbuf-2.38.0/share/locale/en.UTF-8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
29302 openat(AT_FDCWD, "/nix/store/vyibwikjzxwr2l19xhz3b5zmrj73d8sw-gdk-pixbuf-2.38.0/share/locale/en.utf8/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
29302 openat(AT_FDCWD, "/nix/store/vyibwikjzxwr2l19xhz3b5zmrj73d8sw-gdk-pixbuf-2.38.0/share/locale/en/LC_MESSAGES/gdk-pixbuf.mo", O_RDONLY) = -1 ENOENT (No such file or directory)
29302 futex(0x7fd7932acf78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
29302 futex(0x7fd7932acf78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
29302 --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x1c} ---
29302 rt_sigprocmask(SIG_UNBLOCK, [SEGV], NULL, 8) = 0
[...]
```
This looks quite similar to the strace output in #55048.
