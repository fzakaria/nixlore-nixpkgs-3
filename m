From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-fhs-env: upgrade path from "pkgs" to "targetPkgs"?
Date: Tue, 10 Nov 2015 18:43:23 +0000
Message-ID: <10944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10944
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seing as the "pkgs = [ ... ]" argument is deprecated, I have switched to "targetPkgs = pkgs: [ ... ]". One side effect that I stumbled across yesterday is that the contents of /usr/lib differs.

Example expression:
``` nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

(buildFHSUserEnv {
  name = "test-env";
  targetPkgs = pkgs: [ ];
  #pkgs = [ ];
}).env
```
And then some tests:
```
$ echo "for p in /usr/lib/pkgconfig /usr/lib*; do printf \"\np=\$p\n\"; ls -l \$p | head; done" | nix-shell fhs-test.nix 

p=/usr/lib/pkgconfig
ls: cannot access /usr/lib/pkgconfig: No such file or directory

p=/usr/lib
lrwxrwxrwx 1 nobody nogroup 5 Jan  1  1970 /usr/lib -> lib32

p=/usr/lib32
total 600
dr-xr-xr-x 2 nobody nogroup  4096 Jan  1  1970 audit
lrwxrwxrwx 1 nobody nogroup    77 Jan  1  1970 crt1.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib/32/crt1.o
lrwxrwxrwx 1 nobody nogroup    77 Jan  1  1970 crti.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib/32/crti.o
lrwxrwxrwx 1 nobody nogroup    77 Jan  1  1970 crtn.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib/32/crtn.o
dr-xr-xr-x 3 nobody nogroup  4096 Jan  1  1970 gcc
dr-xr-xr-x 2 nobody nogroup 12288 Jan  1  1970 gconv
lrwxrwxrwx 1 nobody nogroup    78 Jan  1  1970 gcrt1.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib/32/gcrt1.o
lrwxrwxrwx 1 nobody nogroup    81 Jan  1  1970 ld-2.21.so -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib/32/ld-2.21.so
lrwxrwxrwx 1 nobody nogroup    84 Jan  1  1970 ld-linux.so.2 -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib/32/ld-linux.so.2

p=/usr/lib64
total 720
dr-xr-xr-x 4 nobody nogroup  4096 Jan  1  1970 32
dr-xr-xr-x 2 nobody nogroup  4096 Jan  1  1970 audit
lrwxrwxrwx 1 nobody nogroup    76 Jan  1  1970 crt1.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib64/crt1.o
lrwxrwxrwx 1 nobody nogroup    76 Jan  1  1970 crti.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib64/crti.o
lrwxrwxrwx 1 nobody nogroup    76 Jan  1  1970 crtn.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib64/crtn.o
dr-xr-xr-x 2 nobody nogroup  4096 Jan  1  1970 gawk
dr-xr-xr-x 3 nobody nogroup  4096 Jan  1  1970 gcc
dr-xr-xr-x 2 nobody nogroup 12288 Jan  1  1970 gconv
lrwxrwxrwx 1 nobody nogroup    77 Jan  1  1970 gcrt1.o -> /nix/store/fzrhfh2v5miv3xlkdhc7k89rj9mlkl1z-test-env-usr-target/lib64/gcrt1.o
```
(Uhm, where is /usr/lib/pkgconfig?)

Use old pkgs instead of targetPkgs:
```
$ echo "for p in /usr/lib/pkgconfig /usr/lib*; do printf \"\np=\$p\n\"; ls -l \$p | head; done" | nix-shell fhs-test.nix 
trace: buildFHSEnv: 'pkgs' option is deprecated, use 'targetPkgs'

p=/usr/lib/pkgconfig
total 4
lrwxrwxrwx 1 nobody nogroup 88 Jan  1  1970 liblzma.pc -> /nix/store/ysdxp7f7qnk4xz7qggnlv1vh54nfj2k9-test-env-usr-target/lib/pkgconfig/liblzma.pc

p=/usr/lib
total 736
dr-xr-xr-x 2 nobody nogroup  4096 Jan  1  1970 audit
lrwxrwxrwx 1 nobody nogroup    74 Jan  1  1970 crt1.o -> /nix/store/ysdxp7f7qnk4xz7qggnlv1vh54nfj2k9-test-env-usr-target/lib/crt1.o
lrwxrwxrwx 1 nobody nogroup    74 Jan  1  1970 crti.o -> /nix/store/ysdxp7f7qnk4xz7qggnlv1vh54nfj2k9-test-env-usr-target/lib/crti.o
lrwxrwxrwx 1 nobody nogroup    74 Jan  1  1970 crtn.o -> /nix/store/ysdxp7f7qnk4xz7qggnlv1vh54nfj2k9-test-env-usr-target/lib/crtn.o
dr-xr-xr-x 2 nobody nogroup  4096 Jan  1  1970 gawk
dr-xr-xr-x 3 nobody nogroup  4096 Jan  1  1970 gcc
dr-xr-xr-x 2 nobody nogroup 12288 Jan  1  1970 gconv
lrwxrwxrwx 1 nobody nogroup    75 Jan  1  1970 gcrt1.o -> /nix/store/ysdxp7f7qnk4xz7qggnlv1vh54nfj2k9-test-env-usr-target/lib/gcrt1.o
lrwxrwxrwx 1 nobody nogroup    78 Jan  1  1970 ld-2.21.so -> /nix/store/ysdxp7f7qnk4xz7qggnlv1vh54nfj2k9-test-env-usr-target/lib/ld-2.21.so
```
(Now I can see /usr/lib/pkgconfig.)

What is the new way of supporting native host arch libraries in /usr/lib?

Or is this simply a missing lib64 symlink?
```
  setupLibDirs_multi = ''
    mkdir -m0755 lib32
    mkdir -m0755 lib64
    ln -s lib32 lib    # <----- change to lib64?
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10944
