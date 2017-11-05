From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beep: can not open device
Date: Sun, 05 Nov 2017 20:52:33 +0000
Message-ID: <31112.c342004536@nixpkgs.nixlore.dev>
In-Reply-To: <31112@nixpkgs.nixlore.dev>
References: <31112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31112#issuecomment-342004536
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, but when I add the user to the `tty` group, I get:

$ beep
ioctl: Operation not permitted
ioctl: Operation not permitted


strace:

```
brk(NULL)                               = 0xa14000
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f516bf35000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
open("/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/tls/x86_64", 0x7ffffb4c5f20) = -1 ENOENT (No such file or directory)
open("/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/tls", 0x7ffffb4c5f20) = -1 ENOENT (No such file or directory)
open("/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/x86_64", 0x7ffffb4c5f20) = -1 ENOENT (No such file or directory)
open("/nix/store/xzx1bv1d7z4mgg6sg6ly0jx609qvka4x-glibc-2.25-49/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\200\6\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1912328, ...}) = 0
mmap(NULL, 3795136, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f516b976000
mprotect(0x7f516bb0c000, 2093056, PROT_NONE) = 0
mmap(0x7f516bd0b000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x195000) = 0x7f516bd0b000
mmap(0x7f516bd11000, 14528, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f516bd11000
close(3)                                = 0
mmap(NULL, 12288, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f516bf32000
arch_prctl(ARCH_SET_FS, 0x7f516bf32700) = 0
mprotect(0x7f516bd0b000, 16384, PROT_READ) = 0
mprotect(0x602000, 4096, PROT_READ)     = 0
mprotect(0x7f516bf38000, 4096, PROT_READ) = 0
brk(NULL)                               = 0xa14000
brk(0xa35000)                           = 0xa35000
rt_sigaction(SIGINT, {sa_handler=0x4010b0, sa_mask=[INT], sa_flags=SA_RESTORER|SA_RESTART, sa_restorer=0x7f516b9a9420}, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=0}, 8) = 0
open("/dev/tty0", O_WRONLY)             = 3
ioctl(3, EVIOCGSND(0), 0x7f516bd11e20)  = -1 ENOTTY (Inappropriate ioctl for device)
ioctl(3, KIOCSOUND, 0xa97)              = -1 EPERM (Operation not permitted)
fstat(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 16), ...}) = 0
dup(2)                                  = 4
fcntl(4, F_GETFL)                       = 0x8002 (flags O_RDWR|O_LARGEFILE)
fstat(4, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 16), ...}) = 0
write(4, "ioctl: Operation not permitted\n", 31ioctl: Operation not permitted
) = 31
close(4)                                = 0
nanosleep({tv_sec=0, tv_nsec=200000000}, NULL) = 0
ioctl(3, KIOCSOUND, 0)                  = -1 EPERM (Operation not permitted)
dup(2)                                  = 4
fcntl(4, F_GETFL)                       = 0x8002 (flags O_RDWR|O_LARGEFILE)
fstat(4, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 16), ...}) = 0
write(4, "ioctl: Operation not permitted\n", 31ioctl: Operation not permitted
) = 31
close(4)                                = 0
close(3)                                = 0
write(1, "\7\7", 2)                     = 2
exit_group(0)                           = ?
+++ exited with 0 +++
```

But even when I run beep as root, nothing beeps. Playing audio (with mpv) works, though.
