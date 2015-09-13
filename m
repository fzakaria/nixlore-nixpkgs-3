From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:33:52 +0000
Message-ID: <9840.c139898505@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139898505
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace` output:

```
sven@linux-etoq:~/libgl-shim> strace -f patchelf --add-needed libX11.so.6 libGL.so.1 -D
execve("/home/sven/.nix-profile/bin/patchelf", ["patchelf", "--add-needed", "libX11.so.6", "libGL.so.1", "-D"], [/* 97 vars */]) = 0
brk(0)                                  = 0x1b1d000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f4acb03b000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
open("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/tls/x86_64/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/tls/x86_64", 0x7ffc7cc46cf0) = -1 ENOENT (No such file or directory)
open("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/tls/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/tls", 0x7ffc7cc46cf0) = -1 ENOENT (No such file or directory)
open("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/x86_64/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/x86_64", 0x7ffc7cc46cf0) = -1 ENOENT (No such file or directory)
open("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
open("/nix/store/caa7csilm0jrxissf994c1dmw6ri7dp7-gcc-4.9.3/lib/tls/x86_64/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/caa7csilm0jrxissf994c1dmw6ri7dp7-gcc-4.9.3/lib/tls/x86_64", 0x7ffc7cc46cf0) = -1 ENOENT (No such file or directory)
open("/nix/store/caa7csilm0jrxissf994c1dmw6ri7dp7-gcc-4.9.3/lib/tls/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/caa7csilm0jrxissf994c1dmw6ri7dp7-gcc-4.9.3/lib/tls", 0x7ffc7cc46cf0) = -1 ENOENT (No such file or directory)
open("/nix/store/caa7csilm0jrxissf994c1dmw6ri7dp7-gcc-4.9.3/lib/x86_64/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/caa7csilm0jrxissf994c1dmw6ri7dp7-gcc-4.9.3/lib/x86_64", 0x7ffc7cc46cf0) = -1 ENOENT (No such file or directory)
open("/nix/store/caa7csilm0jrxissf994c1dmw6ri7dp7-gcc-4.9.3/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\240\260\5\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1007624, ...}) = 0
mmap(NULL, 3188384, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f4acab08000
mprotect(0x7f4acabf3000, 2097152, PROT_NONE) = 0
mmap(0x7f4acadf3000, 45056, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xeb000) = 0x7f4acadf3000
mmap(0x7f4acadfe000, 83616, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f4acadfe000
close(3)                                = 0
open("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libm.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\360W\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=1127110, ...}) = 0
mmap(NULL, 3154264, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f4aca800000
mprotect(0x7f4aca901000, 2097152, PROT_NONE) = 0
mmap(0x7f4acab01000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x101000) = 0x7f4acab01000
close(3)                                = 0
open("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libgcc_s.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0p+\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0444, st_size=99780, ...}) = 0
mmap(NULL, 2184832, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f4aca5e8000
mprotect(0x7f4aca5fd000, 2097152, PROT_NONE) = 0
mmap(0x7f4aca7fd000, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15000) = 0x7f4aca7fd000
close(3)                                = 0
open("/nix/store/q0m70q5wg21hxrixkp1xk4x95sfs2fln-glibc-2.21/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260\n\2\0\0\0\0\0"..., 832) = 832
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f4acb037000
fstat(3, {st_mode=S_IFREG|0555, st_size=1920067, ...}) = 0
mmap(NULL, 3799584, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7f4aca248000
mprotect(0x7f4aca3de000, 2097152, PROT_NONE) = 0
mmap(0x7f4aca5de000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x196000) = 0x7f4aca5de000
mmap(0x7f4aca5e4000, 14880, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7f4aca5e4000
close(3)                                = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f4acb036000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f4acb034000
arch_prctl(ARCH_SET_FS, 0x7f4acb034740) = 0
mprotect(0x7f4aca5de000, 16384, PROT_READ) = 0
mprotect(0x7f4acab01000, 4096, PROT_READ) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f4acb033000
mprotect(0x7f4acadf3000, 36864, PROT_READ) = 0
mprotect(0x7f4acb038000, 4096, PROT_READ) = 0
brk(0)                                  = 0x1b1d000
brk(0x1b3e000)                          = 0x1b3e000
stat("--add-needed", 0x7ffc7cc474a0)    = -1 ENOENT (No such file or directory)
dup(2)                                  = 3
fcntl(3, F_GETFL)                       = 0x8002 (flags O_RDWR|O_LARGEFILE)
fstat(3, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 2), ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f4acb032000
write(3, "stat: No such file or directory\n", 32stat: No such file or directory
) = 32
close(3)                                = 0
munmap(0x7f4acb032000, 4096)            = 0
exit_group(1)                           = ?
+++ exited with 1 +++
```
