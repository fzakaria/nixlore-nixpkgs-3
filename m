From: "thomas-morgan" <thomas-morgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: supercollider: scsynth crashes immediately
Date: Sun, 12 Aug 2018 19:41:50 +0000
Message-ID: <44946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44946
X-GitHub-Login: thomas-morgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use SuperCollider 3.9.1 on NixOS 18.03, but `scsynth -u
57110` fails with this error message:
```
terminate called without an active exception
Aborted
```
`strace scsynth -u 57110` shows this activity leading up to the error:
```
...
openat(AT_FDCWD, "/run/current-system/sw/lib/SuperCollider/plugins/UIUGens.so", O_RDONLY|O_CLOEXEC) = 5
read(5, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\22\0\0\0\0\0\0"..., 832) = 832
fstat(5, {st_mode=S_IFREG|0555, st_size=18992, ...}) = 0
close(5)                                = 0
mmap(NULL, 8392704, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7f97090ec000
mprotect(0x7f97090ed000, 8388608, PROT_READ|PROT_WRITE) = 0
clone(child_stack=0x7f97098ebef0, flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, parent_tidptr=0x7f97098ec9d0, tls=0x7f97098ec700, child_tidptr=0x7f97098ec9d0) = 28399
write(2, "terminate called without an acti"..., 45terminate called without an active exception
) = 45
...
```
It looks like the crash happens while loading the plugin directory.

I ran the following commands to build SuperCollider and run the scsynth executable from the build directory:
```
nix-shell -I nixpkgs=/src/nixpkgs '<nixpkgs>' -A supercollider
genericBuild
./server/scsynth/scsynth -u 57110
```
This time there was no crash.

Here is the same section of the strace of the working scsynth from build directory:
```
...
openat(AT_FDCWD, "/run/current-system/sw/lib/SuperCollider/plugins/UIUGens.so", O_RDONLY|O_CLOEXEC) = 4
read(4, "\177ELF\2\1\1\0\0\0\0\0\0\0\0\0\3\0>\0\1\0\0\0\0\22\0\0\0\0\0\0"..., 832) = 832
fstat(4, {st_mode=S_IFREG|0555, st_size=18992, ...}) = 0
mmap(NULL, 2109616, PROT_READ|PROT_EXEC, MAP_PRIVATE|MAP_DENYWRITE, 4, 0) = 0x7f6c073ce000
mprotect(0x7f6c073d1000, 2093056, PROT_NONE) = 0
mmap(0x7f6c075d0000, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_FIXED|MAP_DENYWRITE, 4, 0x2000) = 0x7f6c075d0000
close(4)                                = 0
openat(AT_FDCWD, "/home/tlm/.nix-profile/lib/libX11.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
...
```
I checked whether the scsynth binary and plugins match, and they do:
```
$ type scsynth
scsynth is /run/current-system/sw/bin/scsynth
$ ls -l /run/current-system/sw/bin/scsynth
lrwxrwxrwx 1 root root 75 Dec 31  1969 /run/current-system/sw/bin/scsynth -> /nix/store/wl38xagnls6f3wv7g6gmwcvvg8v7afdg-supercollider-3.9.1/bin/scsynth
$ ls -l /run/current-system/sw/lib/SuperCollider
lrwxrwxrwx 1 root root 81 Dec 31  1969 /run/current-system/sw/lib/SuperCollider -> /nix/store/wl38xagnls6f3wv7g6gmwcvvg8v7afdg-supercollider-3.9.1/lib/SuperCollider
```
SuperCollider was installed with nixos-rebuild:
```
copying path '/nix/store/wl38xagnls6f3wv7g6gmwcvvg8v7afdg-supercollider-3.9.1' from 'https://cache.nixos.org'...
```
This is my NixOS environment:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.12-rt5, NixOS, 18.03.git.280bcec (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-14.12.471.1f09b77"`
 - nixpkgs: `/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44946
