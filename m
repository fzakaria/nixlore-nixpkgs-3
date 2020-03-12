From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `command not found: rsync` when using rsync with external host
Date: Thu, 12 Mar 2020 21:37:57 +0000
Message-ID: <82439.c598429463@nixpkgs.nixlore.dev>
In-Reply-To: <82439@nixpkgs.nixlore.dev>
References: <82439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82439#issuecomment-598429463
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup both hosts have rsync - both are running nixos.

Here is the strace:
```
strace rsync -arv --exclude=.git chris@192.168.0.49:Projects/64  ~/.
execve("/run/current-system/sw/bin/rsync", ["rsync", "-arv", "--exclude=.git", "chris@192.168.0.49:Projects/64", "/home/chris/."], 0x7ffbffff9bc0 /* 63 vars */) = 0
brk(NULL)                               = 0x248b000
access("/etc/ld-nix.so.preload", R_OK)  = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/x86_64/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/x86_64/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/tls/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/tls", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/x86_64/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/x86_64/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/opengl-driver/lib/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/run/opengl-driver/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls/x86_64/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls/x86_64/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/tls", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/x86_64/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/x86_64/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib", {st_mode=S_IFDIR|0555, st_size=4096, ...}) = 0
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls/x86_64/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls/x86_64/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/tls", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/x86_64/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/x86_64/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/x86_64/libacl.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/x86_64", 0x7ffbffff9130) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/libacl.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\220#\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=45056, ...}) = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7efbff6d6000
mmap(NULL, 41120, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7efbff6cb000
mmap(0x7efbff6cd000, 20480, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7efbff6cd000
mmap(0x7efbff6d2000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x7000) = 0x7efbff6d2000
mmap(0x7efbff6d4000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x8000) = 0x7efbff6d4000
close(3)                                = 0
openat(AT_FDCWD, "/run/opengl-driver/lib/libpopt.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/libpopt.so.0", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0205\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=63208, ...}) = 0
mmap(NULL, 57968, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7efbff6bc000
mmap(0x7efbff6bf000, 32768, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x3000) = 0x7efbff6bf000
mmap(0x7efbff6c7000, 8192, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xb000) = 0x7efbff6c7000
mmap(0x7efbff6c9000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0xc000) = 0x7efbff6c9000
close(3)                                = 0
openat(AT_FDCWD, "/run/opengl-driver/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/aygarb80042l1mgmphklrdy8b97s427m-acl-2.2.53/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls/x86_64/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls/x86_64/x86_64", 0x7ffbffff90d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls/x86_64", 0x7ffbffff90d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls/x86_64", 0x7ffbffff90d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/tls", 0x7ffbffff90d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/x86_64/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/x86_64/x86_64", 0x7ffbffff90d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/x86_64", 0x7ffbffff90d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/x86_64/libc.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/x86_64", 0x7ffbffff90d0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\3\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\260,\2\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=2015288, ...}) = 0
mmap(NULL, 1792416, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7efbff506000
mmap(0x7efbff528000, 1298432, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x22000) = 0x7efbff528000
mmap(0x7efbff665000, 315392, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x15f000) = 0x7efbff665000
mmap(0x7efbff6b2000, 24576, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x1ab000) = 0x7efbff6b2000
mmap(0x7efbff6b8000, 14752, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_ANONYMOUS, -1, 0) = 0x7efbff6b8000
close(3)                                = 0
openat(AT_FDCWD, "/run/opengl-driver/lib/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls/x86_64/x86_64/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls/x86_64/x86_64", 0x7ffbffff8f70) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls/x86_64/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls/x86_64", 0x7ffbffff8f70) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls/x86_64/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls/x86_64", 0x7ffbffff8f70) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/tls", 0x7ffbffff8f70) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/x86_64/x86_64/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/x86_64/x86_64", 0x7ffbffff8f70) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/x86_64/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/x86_64", 0x7ffbffff8f70) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/x86_64/libattr.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/x86_64", 0x7ffbffff8f70) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/057wiyqv8pcl7l1ip23hym74hv5zx2cd-attr-2.4.48/lib/libattr.so.1", O_RDONLY|O_CLOEXEC) = 3
read(3, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\240\"\0\0\0\0\0\0"..., 832) = 832
fstat(3, {st_mode=S_IFREG|0555, st_size=31144, ...}) = 0
mmap(NULL, 28696, PROT_READ, MAP_PRIVATE|MAP_DENYWRITE, 3, 0) = 0x7efbff4fe000
mmap(0x7efbff500000, 12288, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x2000) = 0x7efbff500000
mmap(0x7efbff503000, 4096, PROT_READ, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7efbff503000
mmap(0x7efbff504000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 3, 0x5000) = 0x7efbff504000
close(3)                                = 0
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7efbff4fc000
arch_prctl(ARCH_SET_FS, 0x7efbff4fcb80) = 0
mprotect(0x7efbff6b2000, 16384, PROT_READ) = 0
mprotect(0x7efbff504000, 4096, PROT_READ) = 0
mprotect(0x7efbff6c9000, 4096, PROT_READ) = 0
mprotect(0x7efbff6d4000, 4096, PROT_READ) = 0
mprotect(0x473000, 8192, PROT_READ)     = 0
mprotect(0x7efbff6fe000, 4096, PROT_READ) = 0
rt_sigaction(SIGUSR1, {sa_handler=0x4228b0, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
rt_sigaction(SIGUSR2, {sa_handler=0x4235e0, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
rt_sigaction(SIGCHLD, {sa_handler=0x422820, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
geteuid()                               = 1000
getegid()                               = 100
umask(000)                              = 022
umask(022)                              = 000
brk(NULL)                               = 0x248b000
brk(0x24ac000)                          = 0x24ac000
openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=128690032, ...}) = 0
mmap(NULL, 128690032, PROT_READ, MAP_PRIVATE, 3, 0) = 0x7efbf7a41000
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/5idrh36wgya4cbbg9b8qy0fdghlg0brw-popt-1.16/etc/popt", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/etc/popt", O_RDONLY) = -1 ENOENT (No such file or directory)
stat("/etc/popt.d", 0x7ffbffff6850)     = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/home/chris/.popt", O_RDONLY) = -1 ENOENT (No such file or directory)
rt_sigaction(SIGINT, {sa_handler=0x410c40, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
rt_sigaction(SIGHUP, {sa_handler=0x410c40, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
rt_sigaction(SIGTERM, {sa_handler=0x410c40, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
rt_sigprocmask(SIG_UNBLOCK, [HUP INT USR1 USR2 TERM CHLD], NULL, 8) = 0
rt_sigaction(SIGPIPE, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
rt_sigaction(SIGXFSZ, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER|SA_NOCLDSTOP, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
getcwd("/home/chris/fromLaptopt/usbflash/Haskell", 4095) = 41
socketpair(AF_UNIX, SOCK_STREAM, 0, [3, 4]) = 0
fcntl(3, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(3, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
fcntl(4, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(4, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
socketpair(AF_UNIX, SOCK_STREAM, 0, [5, 6]) = 0
fcntl(5, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(5, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
fcntl(6, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(6, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
clone(child_stack=NULL, flags=CLONE_CHILD_CLEARTID|CLONE_CHILD_SETTID|SIGCHLD, child_tidptr=0x7efbff4fce50) = 17875
close(6)                                = 0
close(3)                                = 0
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/gconv/gconv-modules.cache", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/wx1vk75bpdr65g6xwxbj4rw0pk04v5j3-glibc-2.27/lib/gconv/gconv-modules", O_RDONLY|O_CLOEXEC) = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=56282, ...}) = 0
read(3, "# GNU libc iconv configuration.\n"..., 4096) = 4096
read(3, "1002//\tJUS_I.B1.002//\nmodule\tJUS"..., 4096) = 4096
read(3, "ISO-IR-110//\t\tISO-8859-4//\nalias"..., 4096) = 4096
read(3, "\t\tISO-8859-14//\nalias\tISO_8859-1"..., 4096) = 4096
read(3, "IC-ES//\nalias\tEBCDICES//\t\tEBCDIC"..., 4096) = 4096
read(3, "DIC-CP-ES//\t\tIBM284//\nalias\tCSIB"..., 4096) = 4096
read(3, "\tIBM863//\nalias\tOSF1002035F//\t\tI"..., 4096) = 4096
read(3, "37//\t\tIBM937//\nmodule\tIBM937//\t\t"..., 4096) = 4096
read(3, "JIS//\t\t\tEUC-JP//\nmodule\tEUC-JP//"..., 4096) = 4096
read(3, "ias\tISO2022CN//\t\tISO-2022-CN//\nm"..., 4096) = 4096
read(3, "_5427-EXT//\nalias\tISO_5427EXT//\t"..., 4096) = 4096
brk(0x24cd000)                          = 0x24cd000
read(3, "st\nmodule\tMAC-SAMI//\t\tINTERNAL\t\t"..., 4096) = 4096
read(3, "rom\t\t\tto\t\t\tmodule\t\tcost\nalias\tIB"..., 4096) = 4096
read(3, "TERNAL\t\tIBM9448\t\t1\nmodule\tINTERN"..., 4096) = 3034
read(3, "", 4096)                       = 0
close(3)                                = 0
fcntl(5, F_GETFL)                       = 0x802 (flags O_RDWR|O_NONBLOCK)
fcntl(4, F_GETFL)                       = 0x802 (flags O_RDWR|O_NONBLOCK)
write(4, "\37\0\0\0", 4)                = 4
select(6, [5], NULL, [5], {tv_sec=60, tv_usec=0}zsh:1: command not found: rsync
) = 1 (in [5], left {tv_sec=59, tv_usec=676814})
read(5, "", 4)                          = 0
write(2, "rsync: connection unexpectedly c"..., 74rsync: connection unexpectedly closed (0 bytes received so far) [Receiver]) = 74
write(2, "\n", 1)                       = ? ERESTARTSYS (To be restarted if SA_RESTART is set)
--- SIGCHLD {si_signo=SIGCHLD, si_code=CLD_EXITED, si_pid=17875, si_uid=1000, si_status=127, si_utime=1, si_stime=0} ---
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 127}], WNOHANG, NULL) = 17875
wait4(-1, 0x7ffbffff4514, WNOHANG, NULL) = -1 ECHILD (No child processes)
rt_sigreturn({mask=[]})                 = -1 EINTR (Interrupted system call)
rt_sigaction(SIGUSR1, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
rt_sigaction(SIGUSR2, {sa_handler=SIG_IGN, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7efbff53bc50}, NULL, 8) = 0
wait4(17875, 0x7ffbffff68f4, WNOHANG, NULL) = -1 ECHILD (No child processes)
getpid()                                = 17874
kill(17875, SIGUSR1)                    = -1 ESRCH (No such process)
write(2, "rsync error: remote command not "..., 78rsync error: remote command not found (code 127) at io.c(226) [Receiver=3.1.3]) = 78
write(2, "\n", 1
)                       = 1
exit_group(127)                         = ?
+++ exited with 127 +++
```
