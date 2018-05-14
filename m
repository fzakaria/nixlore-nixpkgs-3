From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpack wants to access /usr/tmp and fails
Date: Mon, 14 May 2018 08:55:44 +0000
Message-ID: <40483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40483
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ touch foofile
$ mpack -s subject foofile blabla@soifnmdsoifmdsoimds.com
No such file or directory
$ strace -etrace=file !! 2>&1 | tail                                                                                                       strace -etrace=file mpack -s subject foofile blabla@soifnmdsoifmdsoimds.com 2>&1 | tail
stat("/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/x86_64", 0x7ffcc01d1530) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6", O_RDONLY|O_CLOEXEC) = 3
lstat("/usr/tmp/mpackBMk4BG", 0x7ffcc01d0990) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "foofile", O_RDONLY)   = 3
stat("/etc/resolv.conf", {st_mode=S_IFREG|0644, st_size=132, ...}) = 0
open("/etc/host.conf", O_RDONLY|O_CLOEXEC) = 4
open("/etc/resolv.conf", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/usr/tmp/mpackBMk4BG", O_RDWR|O_CREAT|O_EXCL, 0644) = -1 ENOENT (No such file or directory)
No such file or directory
+++ exited with 1 +++
```
Spot the access to /usr/tmp above. This seems to be a hardcoded string somewhere in mpack
```
$ strings /nix/store/hlg2q927zdy9hmzvshxypzx0sdhrr7ah-mpack-1.6/bin/mpack  | grep tmp                                                      /usr/tmp
/usr/tmp
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.git.ce0d9d6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `""`
 - channels(clemens): `""`
 - nixpkgs: `/nix/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40483
