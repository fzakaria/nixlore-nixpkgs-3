From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Tue, 11 Aug 2020 04:44:23 +0000
Message-ID: <73077.c671721451@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-671721451
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a segfault (SIGSEGV) in `git` with Sublime Merge from `<nixos-unstable>` and Git from `<nixos-20.03>`. Chasing around the syscalls and core dump, Git used to load (from `sublime-merge` on `<nixos-20.03>` (stable)) just using `/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/`. This matches its closure. The segfaulting Git is calling `openat` & `mmap`ing `/nix/store/xg6ilb...-glibc-2.30/` just fine until after `openat(AT_FDCWD, "/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6", O_RDONLY|O_CLOEXEC)`. The next library load tries `openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)` and others, up to success with `openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3`. This is the last library to be loaded. Here's some annotated `strace` output:
```strace
28473 14:08:33.242925 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/msp4hm62a75pdidlc3s2ymma2g5hsjjk-zlib-1.2.11/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.242977 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/mr8q9cdzmpgc8q8jy2s2fgk50kxmkqjv-pcre2-10.34/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.243015 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
28473 14:08:33.243054 [00007f165d0e7634] read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\240>\2\0\0\0\0\0@\0\0\0\0\0\0\0\30O\37\0\0\0\0\0\0\0\0\0@\08\0\f\0@\0A\0@\0\6\0\0\0\4\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0@\0\0\0\0\0\0\0\240\2\0\0\0\0\0\0\240\2\0\0\0\0\0\0\10\0\0\0\0\0\0\0\3\0\0\0\4\0\0\0\200\214\30\0\0\0\0\0\200\214\30\0\0\0\0\0\200\214\30\0\0\0\0\0P\0\0\0\0\0\0\0P\0\0\0\0\0\0\0 \0\0\0\0\0\0\0\1\0\0\0\4\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0`\25\2\0\0\0\0\0`\25\2\0\0\0\0\0\0\20\0\0\0\0\0\0\1\0\0\0\5\0\0\0\0 \2\0\0\0\0\0\0 \2\0\0\0\0\0\0 \2\0\0\0\0\0\330?\24\0\0\0\0\0\330?\24\0\0\0\0\0\0\20\0\0\0\0\0\0\1\0\0\0\4\0\0\0\0`\26\0\0\0\0\0\0`\26\0\0\0\0\0\0`\26\0\0\0\0\0\270\330\4\0\0\0\0\0\270\330\4\0\0\0\0\0\0\20\0\0\0\0\0\0\1\0\0\0\6\0\0\0HE\33\0\0\0\0\0HU\33\0\0\0\0\0HU\33\0\0\0\0\0\270P\0\0\0\0\0\0\370\217\0\0\0\0\0\0\0\20\0\0\0\0\0\0\2\0\0\0\6\0\0\0\300y\33\0\0\0\0\0\300\211\33\0\0\0\0\0\300\211\33\0\0\0\0\0\360\1\0\0\0\0\0\0\360\1\0\0\0\0\0\0\10\0\0\0\0\0\0\0\4\0\0\0\4\0\0\0\340\2\0\0\0\0\0\0\340\2\0\0\0\0\0\0\340\2\0\0\0\0\0\0D\0\0\0\0\0\0\0D\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0\7\0\0\0\4\0\0\0HE\33\0\0\0\0\0HU\33\0\0\0\0\0HU\33\0\0\0\0\0\20\0\0\0\0\0\0\0\220\0\0\0\0\0\0\0\10\0\0\0\0\0\0\0P\345td\4\0\0\0\320\214\30\0\0\0\0\0\320\214\30\0\0\0\0\0\320\214\30\0\0\0\0\0lb\0\0\0\0\0\0lb\0\0\0\0\0\0\4\0\0\0\0\0\0\0Q\345td\6\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\20\0\0\0\0\0\0\0R\345td\4\0\0\0HE\33\0\0\0\0\0HU\33\0\0\0\0\0HU\33\0\0\0\0\0\270:\0\0\0\0\0\0\270:\0\0\0\0\0\0\1\0\0\0\0\0\0\0\4\0\0\0\24\0\0\0\3\0\0\0GNU\0\t\17\213\214{\33h2\214\342l\215\24\33`\300\243\300@V\4\0\0\0\20\0\0\0\1\0\0\0GNU\0\0\0\0\0\2\0\0\0\6\0\0\0 \0\0\0\0\0\0\0\363\3\0\0\f\0\0\0\0\1\0\0\16\0\0\0\0000\20D\240 \2\1", 832) = 832
28473 14:08:33.243093 [00007f165d0e7763] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f165cfd0000
28473 14:08:33.243130 [00007f165d0e73f3] fstat(3, {st_dev=makedev(0, 0x1d), st_ino=90879188, st_mode=S_IFREG|0555, st_nlink=2, st_uid=0, st_gid=0, st_blksize=4096, st_blocks=4016, st_size=2056024, st_atime=1597082851 /* 2020-08-10T11:07:31.856901565-0700 */, st_atime_nsec=856901565, st_mtime=1 /* 1969-12-31T16:00:01-0800 */, st_mtime_nsec=0, st_ctime=1595910015 /* 2020-07-27T21:20:15.759091262-0700 */, st_ctime_nsec=759091262}) = 0
28473 14:08:33.243180 [00007f165d0e7763] mmap(NULL, 1828160, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f165ce11000
28473 14:08:33.243231 [00007f165d0e7817] mprotect(0x7f165ce33000, 1650688, PROT_NONE) = 0
28473 14:08:33.243311 [00007f165d0e7763] mmap(0x7f165ce33000, 1327104, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7f165ce33000
28473 14:08:33.243355 [00007f165d0e7763] mmap(0x7f165cf77000, 319488, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x166000) = 0x7f165cf77000
28473 14:08:33.243392 [00007f165d0e7763] mmap(0x7f165cfc6000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1b4000) = 0x7f165cfc6000
28473 14:08:33.243532 [00007f165d0e7763] mmap(0x7f165cfcc000, 13632, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f165cfcc000
28473 14:08:33.243596 [00007f165d0e74a7] close(3) = 0
28473 14:08:33.243644 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.243692 [00007f165d0e73b5] stat("/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/haswell/x86_64", 0x7ffc23768310) = -1 ENOENT (No such file or directory)
28473 14:08:33.243731 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.243771 [00007f165d0e73b5] stat("/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/haswell", 0x7ffc23768310) = -1 ENOENT (No such file or directory)
28473 14:08:33.243808 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.243846 [00007f165d0e73b5] stat("/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/x86_64", 0x7ffc23768310) = -1 ENOENT (No such file or directory)
28473 14:08:33.243882 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.243920 [00007f165d0e73b5] stat("/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/tls", 0x7ffc23768310) = -1 ENOENT (No such file or directory)
28473 14:08:33.243957 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/haswell/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.243995 [00007f165d0e73b5] stat("/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/haswell/x86_64", 0x7ffc23768310) = -1 ENOENT (No such file or directory)
28473 14:08:33.244032 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/haswell/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.244069 [00007f165d0e73b5] stat("/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/haswell", 0x7ffc23768310) = -1 ENOENT (No such file or directory)
28473 14:08:33.244106 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/x86_64/libdl.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
28473 14:08:33.244144 [00007f165d0e73b5] stat("/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/x86_64", 0x7ffc23768310) = -1 ENOENT (No such file or directory)
28473 14:08:33.244181 [00007f165d0e756d] openat(AT_FDCWD, "/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libdl.so.2", O_RDONLY|O_CLOEXEC) = 3
28473 14:08:33.244222 [00007f165d0e7634] read(3,  <unfinished ...>
28473 14:08:33.244258 [00007f165d0e7634] <... read resumed>"\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0 \21\0\0\0\0\0\0@\0\0\0\0\0\0\0`@\0\0\0\0\0\0\0\0\0\0@\08\0\t\0@\0\36\0\35\0\1\0\0\0\4\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0`\r\0\0\0\0\0\0`\r\0\0\0\0\0\0\0\20\0\0\0\0\0\0\1\0\0\0\5\0\0\0\0\20\0\0\0\0\0\0\0\20\0\0\0\0\0\0\0\20\0\0\0\0\0\0\301\r\0\0\0\0\0\0\301\r\0\0\0\0\0\0\0\20\0\0\0\0\0\0\1\0\0\0\4\0\0\0\0 \0\0\0\0\0\0\0 \0\0\0\0\0\0\0 \0\0\0\0\0\0\354\6\0\0\0\0\0\0\354\6\0\0\0\0\0\0\0\20\0\0\0\0\0\0\1\0\0\0\6\0\0\0\330,\0\0\0\0\0\0\330<\0\0\0\0\0\0\330<\0\0\0\0\0\0000\3\0\0\0\0\0\0\270\3\0\0\0\0\0\0\0\20\0\0\0\0\0\0\2\0\0\0\6\0\0\0\370,\0\0\0\0\0\0\370<\0\0\0\0\0\0\370<\0\0\0\0\0\0000\2\0\0\0\0\0\0000\2\0\0\0\0\0\0\10\0\0\0\0\0\0\0\4\0\0\0\4\0\0\08\2\0\0\0\0\0\08\2\0\0\0\0\0\08\2\0\0\0\0\0\0D\0\0\0\0\0\0\0D\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0P\345td\4\0\0\0\244 \0\0\0\0\0\0\244 \0\0\0\0\0\0\244 \0\0\0\0\0\0\324\0\0\0\0\0\0\0\324\0\0\0\0\0\0\0\4\0\0\0\0\0\0\0Q\345td\6\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\20\0\0\0\0\0\0\0R\345td\4\0\0\0\330,\0\0\0\0\0\0\330<\0\0\0\0\0\0\330<\0\0\0\0\0\0(\3\0\0\0\0\0\0(\3\0\0\0\0\0\0\1\0\0\0\0\0\0\0\4\0\0\0\24\0\0\0\3\0\0\0GNU\0\3\304\241\265;h,=\3418sU\177\221w\362\306\24V\366\4\0\0\0\20\0\0\0\1\0\0\0GNU\0\0\0\0\0\2\0\0\0\6\0\0\0 \0\0\0\0\0\0\0\33\0\0\0\33\0\0\0\2\0\0\0\7\0\0\0\230\2\21\0\200H\0\4\22\0 @\203(\10\236\33\0\0\0\0\0\0\0\34\0\0\0\0\0\0\0\0\0\0\0\35\0\0\0\0\0\0\0\36\0\0\0\0\0\0\0\37\0\0\0\0\0\0\0 \0\0\0\0\0\0\0!\0\0\0#\0\0\0$\0\0\0&\0\0\0'\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0(\0\0\0)\0\0\0\0\0\0\0\0\0\0\0\353\26\251\30a\257\0\371\301S\200\30\273\25sB\257\304M\17\221!\374\370\6\2\4\371\3733\373\17\371\31sB\372\31sB\225\263_\31\177\236\320\30a\242\222\6", 832) = 832
28473 14:08:33.244301 [00007f165d0e73f3] fstat(3,  <unfinished ...>
28473 14:08:33.244328 [00007f165d0e73f3] <... fstat resumed>{st_dev=makedev(0, 0x1d), st_ino=91215983, st_mode=S_IFREG|0555, st_nlink=2, st_uid=0, st_gid=0, st_blksize=4096, st_blocks=40, st_size=18400, st_atime=1596752821 /* 2020-08-06T15:27:01.494330980-0700 */, st_atime_nsec=494330980, st_mtime=1 /* 1969-12-31T16:00:01-0800 */, st_mtime_nsec=0, st_ctime=1595912221 /* 2020-07-27T21:57:01.088005191-0700 */, st_ctime_nsec=88005191}) = 0
28473 14:08:33.244373 [00007f165d0e7763] mmap(NULL, 16528, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f165ce0c000
28473 14:08:33.244412 [00007f165d0e7763] mmap(0x7f165ce0d000, 4096, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1000 <unfinished ...>
28473 14:08:33.244451 [00007f165d0e7763] <... mmap resumed>) = 0x7f165ce0d000
28473 14:08:33.244481 [00007f165d0e7763] mmap(0x7f165ce0e000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000 <unfinished ...>
28473 14:08:33.244544 [00007f165d0e7763] <... mmap resumed>) = 0x7f165ce0e000
28473 14:08:33.244595 [00007f165d0e7763] mmap(0x7f165ce0f000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000 <unfinished ...>
28473 14:08:33.244707 [00007f165d0e7763] <... mmap resumed>) = 0x7f165ce0f000
28473 14:08:33.244736 [00007f165d0e74a7] close(3 <unfinished ...>
28473 14:08:33.244784 [00007f165d0e74a7] <... close resumed>) = 0
28473 14:08:33.244842 [00007f165d0e7763 /* ld-2.30.so <mmap64+67> */] mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0 <unfinished ...>
28473 14:08:33.244881 [00007f165d0e7763] <... mmap resumed>) = 0x7f165ce0a000
28473 14:08:33.244923 [00007f165d0ceb1c /* ld-2.30.so <init_tls+204> */] arch_prctl(ARCH_SET_FS, 0x7f165ce0ab80 <unfinished ...>
28473 14:08:33.244962 [00007f165d0ceb1c] <... arch_prctl resumed>) = 0
28473 14:08:33.245112 [00007f165d0e7817 /* ld-2.30.so <mprotect+7> */] mprotect(0x7f165cfc6000, 16384, PROT_READ <unfinished ...>
28473 14:08:33.245196 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.245246 [00007f165d0e7817 /* ld-2.30.so <mprotect+7> */] mprotect(0x7f165ce0f000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.245289 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.245360 [00007f165d0e7817] mprotect(0x7f165cfed000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.245445 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.245482 [00007f165d0e7817] mprotect(0x7f165d00b000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.245524 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.245796 [00007f165d0e7817] mprotect(0x7f165d015000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.246080 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.246143 [00007f165d0e7817] mprotect(0x7f165d032000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.246248 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.246319 [00007f165d0e7817] mprotect(0x7f165d0c3000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.246356 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.246392 [00007f165d0e7817] mprotect(0x7f165d0c9000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.246424 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.247231 [00007f165d0e7817 /* ld-2.30.so <mprotect+7> */] mprotect(0x6c5000, 16384, PROT_READ <unfinished ...>
28473 14:08:33.247293 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.247412 [00007f165d0e7817 /* ld-2.30.so <mprotect+7> */] mprotect(0x7f165d0f5000, 4096, PROT_READ <unfinished ...>
28473 14:08:33.247472 [00007f165d0e7817] <... mprotect resumed>) = 0
28473 14:08:33.247512 [00007f165cfd8892 /* libc-2.30.so <sighandler_setxid+233> */] set_tid_address(0x7f165ce0ae50 <unfinished ...>
28473 14:08:33.247551 [00007f165cfd8892] <... set_tid_address resumed>) = 28473
28473 14:08:33.247741 [00007f165cfd88dd /* libpthread-2.30.so <__pthread_initialize_minimal+109> */] set_robust_list(0x7f165ce0ae60, 24 <unfinished ...>
28473 14:08:33.247784 [00007f165cfd88dd] <... set_robust_list resumed>) = 0
28473 14:08:33.247821 [00007f165cfe5030 /* libpthread-2.30.so <__libc_sigaction+176> */] rt_sigaction(SIGRTMIN, {sa_handler=0x7f165cfd86a0, sa_mask=[], sa_flags=SA_RESTORER|SA_SIGINFO, sa_restorer=0x7f165cfe4f70},  <unfinished ...>
28473 14:08:33.247864 [00007f165cfe5030] <... rt_sigaction resumed>NULL, 8) = 0
28473 14:08:33.247896 [00007f165cfe5030 /* libpthread-2.30.so <__libc_sigaction+176> */] rt_sigaction(SIGRT_1, {sa_handler=0x7f165cfd8740, sa_mask=[], sa_flags=SA_RESTORER|SA_RESTART|SA_SIGINFO, sa_restorer=0x7f165cfe4f70},  <unfinished ...>
28473 14:08:33.247941 [00007f165cfe5030] <... rt_sigaction resumed>NULL, 8) = 0
28473 14:08:33.247973 [00007f165cfd89c3 /* libpthread-2.30.so.0 <__pthread_initialize_minimal+339> */] rt_sigprocmask(SIG_UNBLOCK, [RTMIN RT_1],  <unfinished ...>
28473 14:08:33.248013 [00007f165cfd89c3] <... rt_sigprocmask resumed>NULL, 8) = 0
28473 14:08:33.248050 [00007f165ceffbd8 /* libc-2.30.so <getrlimit64+24> */] prlimit64(0, RLIMIT_STACK, NULL,  <unfinished ...>
28473 14:08:33.248090 [00007f165ceffbd8] <... prlimit64 resumed>{rlim_cur=8192*1024, rlim_max=RLIM64_INFINITY}) = 0
28473 14:08:33.248221 [00007f165cfe229e /* libpthread-2.30.so.0 <__pthread_once_slow+190> */] futex(0x7f165ce10048, FUTEX_WAKE_PRIVATE, 2147483647) = 0
28473 14:08:33.248306 [00007f165cf00087 /* libc-2.30.so <brk+7> */] brk(NULL /* $0xc */) = 0x215a000
28473 14:08:33.248360 [00007f165cf00087 /* libc-2.30.so <brk+7> */] brk(0x217b000) = 0x217b000
28473 14:08:33.248435 [0000000000000000] --- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
28473 14:08:33.544344 [????????????????] +++ killed by SIGSEGV (core dumped) +++
```
`/nix/store/7p1v1b...-glibc-2.31/` is only found in Sublime Merge's closure. `openat(AT_FDCWD, "/nix/store/bj075giskvll56sd241rvmbrny40fwzz-libredirect-0/lib/libredirect.so", O_RDONLY|O_CLOEXEC) = 3` was the first load of this process (created via glibc's `<_clone>` AFAICT). In Git's `execve()`, there is no `NIX_REDIRECTS` environment entry, but Sublime Merge is passed `"NIX_REDIRECTS=/usr/bin/pkexec=/run/wrappers/bin/pkexec:/bin/true=/nix/store/vssdbs9s059qm5rqpw5q25z3c2d065f7-coreutils-8.31/bin/true"`.

For some extra debugging information, Sublime Merge's process tree loads `libredirect.so` three different times.
```
PID 28455 (root): execve("…/bin/sublime_merge`, ["sublime_merge", "."], …)
[28455] /nix/store/bj075giskvll56sd241rvmbrny40fwzz-libredirect-0/lib/libredirect.so
libredirect.so -> 0x00007f5f044e5000 (r-x) +8192 (private, fixed, denywrite)
libredirect.so -> 0x00007f5f044e7000 (r--) +4096 (private, fixed, denywrite)
libredirect.so -> 0x00007f5f044e8000 (rw-) +8192 (private, fixed, denywrite)
PID 28456 (parent 28455): clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7f5f03c96b10)
PID 28457 (parent 28456): clone(child_stack=0x7f5ef549bff0, flags=CLONE_VM|CLONE_VFORK|SIGCHLD)
PID 28457: execve("/nix/store/9a67fh1alv0xr15fzm26lq7g63ivbxcw-sublime-merge-bin-2020/.sublime_merge-wrapped", ["/nix/store/9a67fh1alv0xr15fzm26lq7g63ivbxcw-sublime-merge-bin-2020/sublime_merge", "--multiinstance", "."], …)
[28457] /nix/store/bj075giskvll56sd241rvmbrny40fwzz-libredirect-0/lib/libredirect.so
libredirect.so -> 0x00007fac7c8e0000 (r-x) +8192 (private, fixed, denywrite)
libredirect.so -> 0x00007fac7c8e2000 (r--) +4096 (private, fixed, denywrite)
libredirect.so -> 0x00007fac7c8e3000 (rw-) +8192 (private, fixed, denywrite)
PID 28468 (parent 28457): clone(child_stack=0x7fac4fffeeb0, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tid=[28468], tls=0x7fac4ffff700, child_tidptr=0x7fac4ffff9d0)
PID 28468: prctl(PR_SET_NAME, "git_queue")
PID 28473 (parent 28468): clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD)
PID 28473: execve("/nix/store/rz1x5fv1pxavdzmx8dlbdw9kc542xf8n-git-2.25.4/bin/git", ["git", "add", …], …)
[28473] /nix/store/bj075giskvll56sd241rvmbrny40fwzz-libredirect-0/lib/libredirect.so
libredirect.so -> 0x00007f165d0c6000 (r-x) +8192 (private, fixed, denywrite)
libredirect.so -> 0x00007f165d0c8000 (r--) +4096 (private, fixed, denywrite)
libredirect.so -> 0x00007f165d0c9000 (rw-) +8192 (private, fixed, denywrite)
```
The SIGSEGV takes a path through `0x00007f165d0c65b4`, which is Git's mapping of libredirect. The `objdump -d` disassembly of `libredirect.so` shows that `0x1570: <open64>` is taken, with a segfault at `0x15af: <open64+0x3f>`, `callq  10d0 <dlsym@plt>`. Here's the `coredumpctl debug …` backtrace:
```
(gdb) bt
#0  0x0000000000000000 in ?? ()
#1  0x00007f165ce0d3e0 in dlsym () from /nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib/libdl.so.2
#2  0x00007f165d0c65b4 in open64 () from /nix/store/bj075giskvll56sd241rvmbrny40fwzz-libredirect-0/lib/libredirect.so
#3  0x00000000005bee39 in sanitize_stdfds ()
#4  0x0000000000405f52 in main ()
```
This is the original source of `libredirect.so`, `libredirect.c`:
```c
static const char * rewrite(const char * path, char * buf)
{
    if (path == NULL) return path;
    for (int n = 0; n < nrRedirects; ++n) {
        int len = strlen(from[n]);
        if (strncmp(path, from[n], len) != 0) continue;
        if (snprintf(buf, PATH_MAX, "%s%s", to[n], path + len) >= PATH_MAX)
            abort();
        return buf;
    }

    return path;
}
```
```c
int open64(const char * path, int flags, ...)
{
    int (*open64_real) (const char *, int, mode_t) = dlsym(RTLD_NEXT, "open64");
    mode_t mode = 0;
    if (open_needs_mode(flags)) {
        va_list ap;
        va_start(ap, flags);
        mode = va_arg(ap, mode_t);
        va_end(ap);
    }
    char buf[PATH_MAX];
    return open64_real(rewrite(path, buf), flags, mode);
}
```
And this is the `objdump -d` disassembly, annotated:
```
00000000000010fa <open64.cold>:
    10fa:	e8 51 ff ff ff       	callq  1050 <abort@plt>
```
```
0000000000001570 <open64>: # backtrace #2
    1570:	41 57                	push   %r15
    1572:	49 89 ff             	mov    %rdi,%r15
    1575:	48 c7 c7 ff ff ff ff 	mov    $0xffffffffffffffff,%rdi
    157c:	41 56                	push   %r14
    157e:	41 55                	push   %r13
    1580:	41 54                	push   %r12
    1582:	55                   	push   %rbp
    1583:	89 f5                	mov    %esi,%ebp
    1585:	48 8d 35 95 1a 00 00 	lea    0x1a95(%rip),%rsi        # 3021 <_fini+0xd95>
    158c:	53                   	push   %rbx
    158d:	48 81 ec 88 10 00 00 	sub    $0x1088,%rsp
    1594:	48 89 94 24 60 10 00 	mov    %rdx,0x1060(%rsp)
    159b:	00 
    159c:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
    15a3:	00 00 
    15a5:	48 89 84 24 48 10 00 	mov    %rax,0x1048(%rsp)
    15ac:	00 
    15ad:	31 c0                	xor    %eax,%eax
    15af:	e8 1c fb ff ff       	callq  10d0 <dlsym@plt>         # backtrace #2 (ip 0x00007f165d0c65af; offset -0x7f165d0c500)
    15b4:	48 89 c3             	mov    %rax,%rbx
    15b7:	40 f6 c5 40          	test   $0x40,%bpl
    15bb:	0f 85 7f 00 00 00    	jne    1640 <open64+0xd0>
    15c1:	89 e8                	mov    %ebp,%eax
    15c3:	45 31 ed             	xor    %r13d,%r13d
    15c6:	25 00 00 41 00       	and    $0x410000,%eax
    15cb:	3d 00 00 41 00       	cmp    $0x410000,%eax
    15d0:	74 6e                	je     1640 <open64+0xd0>
    15d2:	8b 05 68 42 00 00    	mov    0x4268(%rip),%eax        # 5840 <nrRedirects>
    15d8:	85 c0                	test   %eax,%eax
    15da:	0f 8e de 00 00 00    	jle    16be <open64+0x14e>
    15e0:	83 e8 01             	sub    $0x1,%eax
    15e3:	45 31 e4             	xor    %r12d,%r12d
    15e6:	4c 8d 35 53 3e 00 00 	lea    0x3e53(%rip),%r14        # 5440 <from>
    15ed:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
    15f2:	4b 8b 34 e6          	mov    (%r14,%r12,8),%rsi
    15f6:	44 89 64 24 14       	mov    %r12d,0x14(%rsp)
    15fb:	48 89 f7             	mov    %rsi,%rdi
    15fe:	48 89 74 24 08       	mov    %rsi,0x8(%rsp)
    1603:	e8 68 fa ff ff       	callq  1070 <strlen@plt>
    1608:	48 8b 74 24 08       	mov    0x8(%rsp),%rsi
    160d:	4c 89 ff             	mov    %r15,%rdi
    1610:	4c 63 c0             	movslq %eax,%r8
    1613:	4c 89 c2             	mov    %r8,%rdx
    1616:	4c 89 04 24          	mov    %r8,(%rsp)
    161a:	e8 41 fa ff ff       	callq  1060 <strncmp@plt>
    161f:	4c 8b 04 24          	mov    (%rsp),%r8
    1623:	85 c0                	test   %eax,%eax
    1625:	74 49                	je     1670 <open64+0x100>
    1627:	49 8d 44 24 01       	lea    0x1(%r12),%rax
    162c:	4c 39 64 24 18       	cmp    %r12,0x18(%rsp)
    1631:	0f 84 87 00 00 00    	je     16be <open64+0x14e>
    1637:	49 89 c4             	mov    %rax,%r12
    163a:	eb b6                	jmp    15f2 <open64+0x82>
    163c:	0f 1f 40 00          	nopl   0x0(%rax)
    1640:	48 8d 84 24 c0 10 00 	lea    0x10c0(%rsp),%rax
    1647:	00 
    1648:	c7 44 24 28 10 00 00 	movl   $0x10,0x28(%rsp)
    164f:	00 
    1650:	44 8b ac 24 60 10 00 	mov    0x1060(%rsp),%r13d
    1657:	00 
    1658:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
    165d:	48 8d 84 24 50 10 00 	lea    0x1050(%rsp),%rax
    1664:	00 
    1665:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
    166a:	e9 63 ff ff ff       	jmpq   15d2 <open64+0x62>
    166f:	90                   	nop
    1670:	4c 63 64 24 14       	movslq 0x14(%rsp),%r12
    1675:	4c 8d 74 24 40       	lea    0x40(%rsp),%r14
    167a:	4d 01 f8             	add    %r15,%r8
    167d:	48 83 ec 08          	sub    $0x8,%rsp
    1681:	41 50                	push   %r8
    1683:	b9 00 10 00 00       	mov    $0x1000,%ecx
    1688:	ba 01 00 00 00       	mov    $0x1,%edx
    168d:	4c 89 f7             	mov    %r14,%rdi
    1690:	48 8d 05 a9 39 00 00 	lea    0x39a9(%rip),%rax        # 5040 <to>
    1697:	4c 8d 05 62 19 00 00 	lea    0x1962(%rip),%r8        # 3000 <_fini+0xd74>
    169e:	be 00 10 00 00       	mov    $0x1000,%esi
    16a3:	4e 8b 0c e0          	mov    (%rax,%r12,8),%r9
    16a7:	31 c0                	xor    %eax,%eax
    16a9:	e8 92 f9 ff ff       	callq  1040 <__snprintf_chk@plt>
    16ae:	5a                   	pop    %rdx
    16af:	59                   	pop    %rcx
    16b0:	3d ff 0f 00 00       	cmp    $0xfff,%eax
    16b5:	0f 8f 3f fa ff ff    	jg     10fa <open64.cold>
    16bb:	4d 89 f7             	mov    %r14,%r15
    16be:	44 89 ea             	mov    %r13d,%edx
    16c1:	89 ee                	mov    %ebp,%esi
    16c3:	4c 89 ff             	mov    %r15,%rdi
    16c6:	ff d3                	callq  *%rbx
    16c8:	48 8b 9c 24 48 10 00 	mov    0x1048(%rsp),%rbx
    16cf:	00 
    16d0:	64 48 33 1c 25 28 00 	xor    %fs:0x28,%rbx
    16d7:	00 00 
    16d9:	75 12                	jne    16ed <open64+0x17d>
    16db:	48 81 c4 88 10 00 00 	add    $0x1088,%rsp
    16e2:	5b                   	pop    %rbx
    16e3:	5d                   	pop    %rbp
    16e4:	41 5c                	pop    %r12
    16e6:	41 5d                	pop    %r13
    16e8:	41 5e                	pop    %r14
    16ea:	41 5f                	pop    %r15
    16ec:	c3                   	retq   
    16ed:	e8 8e f9 ff ff       	callq  1080 <__stack_chk_fail@plt>
    16f2:	66 66 2e 0f 1f 84 00 	data16 nopw %cs:0x0(%rax,%rax,1)
    16f9:	00 00 00 00 
    16fd:	0f 1f 00             	nopl   (%rax)
```
(`0x3021`, over in `.rodata`, is `open64\x00`.)

The `open64_real` indirection has been inlined, as well as the whole `rewrite` call. `<dlsym@plt>` is called before any of the rewrite machinery, or AFAICT any chances for jumps. `dlsym` is never called again in the function. The earliest possible jump is at `0x166a <open64+0xfa>`, back to `0x15d2 <open64+0x62>`, after our `dlsym` call at `<open64+0x3f>`.

Looking at [`man dlsym(3)`](https://man7.org/linux/man-pages/man3/dlsym.3.html), the `RTLD_NEXT` pseudo-handle is described as:
```
RTLD_NEXT
       Find the next occurrence of the desired symbol in the search
       order after the current object.  This allows one to provide a
       wrapper around a function in another shared object, so that,
       for example, the definition of a function in a preloaded
       shared object (see LD_PRELOAD in ld.so(8)) can find and invoke
       the "real" function provided in another shared object (or for
       that matter, the "next" definition of the function in cases
       where there are multiple layers of preloading).
```
I'm wondering if `glibc` is preferring to load itself for `libc` upon `RTLD_NEXT`, as it's I think maybe basing from the original `libredirect.so` position in a search path?

Here's [`glibc-2.30/elf/dl-sym.c`](https://github.com/bminor/glibc/blob/glibc-2.30/elf/dl-sym.c#L97-L153) & [`glibc-2.31/elf/dl-sym.c`](https://github.com/bminor/glibc/blob/glibc-2.31/elf/dl-sym.c#L107-L167), and here's the patch from Nixpkgs's 2.30 to 2.31:

`diff -u glibc-{2.30,2.31}/elf/dl-sym.c`
```patch
--- glibc-2.30/elf/dl-sym.c	2019-07-31 21:29:31.000000000 -0700
+++ glibc-2.31/elf/dl-sym.c	2020-02-01 03:52:50.000000000 -0800
@@ -1,5 +1,5 @@
 /* Look up a symbol in a shared object loaded by `dlopen'.
-   Copyright (C) 1999-2019 Free Software Foundation, Inc.
+   Copyright (C) 1999-2020 Free Software Foundation, Inc.
    This file is part of the GNU C Library.
 
    The GNU C Library is free software; you can redistribute it and/or
@@ -14,7 +14,7 @@
 
    You should have received a copy of the GNU Lesser General Public
    License along with the GNU C Library; if not, see
-   <http://www.gnu.org/licenses/>.  */
+   <https://www.gnu.org/licenses/>.  */
 
 #include <assert.h>
 #include <stddef.h>
@@ -80,6 +80,18 @@
 					args->flags, NULL);
 }
 
+/* Return the link map containing the caller address.  */
+static inline struct link_map *
+find_caller_link_map (ElfW(Addr) caller)
+{
+  struct link_map *l = _dl_find_dso_for_object (caller);
+  if (l != NULL)
+    return l;
+  else
+    /* If the address is not recognized the call comes from the main
+       program (we hope).  */
+    return GL(dl_ns)[LM_ID_BASE]._ns_loaded;
+}
 
 static void *
 do_sym (void *handle, const char *name, void *who,
@@ -89,13 +101,13 @@
   lookup_t result;
   ElfW(Addr) caller = (ElfW(Addr)) who;
 
-  struct link_map *l = _dl_find_dso_for_object (caller);
-  /* If the address is not recognized the call comes from the main
-     program (we hope).  */
-  struct link_map *match = l ? l : GL(dl_ns)[LM_ID_BASE]._ns_loaded;
+  /* Link map of the caller if needed.  */
+  struct link_map *match = NULL;
 
   if (handle == RTLD_DEFAULT)
     {
+      match = find_caller_link_map (caller);
+
       /* Search the global scope.  We have the simple case where
 	 we look up in the scope of an object which was part of
 	 the initial binary.  And then the more complex part
@@ -128,6 +140,8 @@
     }
   else if (handle == RTLD_NEXT)
     {
+      match = find_caller_link_map (caller);
+
       if (__glibc_unlikely (match == GL(dl_ns)[LM_ID_BASE]._ns_loaded))
 	{
 	  if (match == NULL
@@ -187,6 +201,9 @@
 	  unsigned int ndx = (ref - (ElfW(Sym) *) D_PTR (result,
 							 l_info[DT_SYMTAB]));
 
+	  if (match == NULL)
+	    match = find_caller_link_map (caller);
+
 	  if ((match->l_audit_any_plt | result->l_audit_any_plt) != 0)
 	    {
 	      unsigned int altvalue = 0;
@@ -198,17 +215,20 @@
 
 	      for (unsigned int cnt = 0; cnt < GLRO(dl_naudit); ++cnt)
 		{
+		  struct auditstate *match_audit
+		    = link_map_audit_state (match, cnt);
+		  struct auditstate *result_audit
+		    = link_map_audit_state (result, cnt);
 		  if (afct->symbind != NULL
-		      && ((match->l_audit[cnt].bindflags & LA_FLG_BINDFROM)
-			  != 0
-			  || ((result->l_audit[cnt].bindflags & LA_FLG_BINDTO)
+		      && ((match_audit->bindflags & LA_FLG_BINDFROM) != 0
+			  || ((result_audit->bindflags & LA_FLG_BINDTO)
 			      != 0)))
 		    {
 		      unsigned int flags = altvalue | LA_SYMB_DLSYM;
 		      uintptr_t new_value
 			= afct->symbind (&sym, ndx,
-					 &match->l_audit[cnt].cookie,
-					 &result->l_audit[cnt].cookie,
+					 &match_audit->cookie,
+					 &result_audit->cookie,
 					 &flags, strtab + ref->st_name);
 		      if (new_value != (uintptr_t) sym.st_value)
 			{
```
I have no idea if these glibc changes to discovery are relevant.

EDIT: Path & string checks:

In terms of `strings /nix/store/rz1x5fv1pxavdzmx8dlbdw9kc542xf8n-git-2.25.4/bin/git`, `libc` shows for:
```
/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/ld-linux-x86-64.so.2
libc.so.6
__libc_start_main
/nix/store/msp4hm62a75pdidlc3s2ymma2g5hsjjk-zlib-1.2.11/lib:/nix/store/mr8q9cdzmpgc8q8jy2s2fgk50kxmkqjv-pcre2-10.34/lib:/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib
__libc_csu_fini
__libc_start_main@@GLIBC_2.2.5
__libc_csu_init
```
And `libdl` does not show. `libdl` does show in `strings /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6`:
```
__libdl_freeres
__libdl_freeres
```
For `readelf -d /nix/store/rz1x5fv1pxavdzmx8dlbdw9kc542xf8n-git-2.25.4/bin/git`,
```
Dynamic section at offset 0x2c75e0 contains 33 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libpcre2-8.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libz.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [librt.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/msp4hm62a75pdidlc3s2ymma2g5hsjjk-zlib-1.2.11/lib:/nix/store/mr8q9cdzmpgc8q8jy2s2fgk50kxmkqjv-pcre2-10.34/lib:/nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib]
```
And `readelf -d /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6`,
```
Dynamic section at offset 0x1b79c0 contains 27 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000000e (SONAME)             Library soname: [libc.so.6]
```
Pretty sure it's getting requested via libredirect. `readelf -d /nix/store/bj075giskvll56sd241rvmbrny40fwzz-libredirect-0/lib/libredirect.so`:
```
Dynamic section at offset 0x3d60 contains 29 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/7p1v1b6ys9fydg5kdqvr5mpr8svhwf4p-glibc-2.31/lib]
```
Holy crap, this is our problem, I think.
