From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dvtm doesn't build for aarch64
Date: Sat, 28 Mar 2020 04:13:55 +0000
Message-ID: <83575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83575
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently [dvtm](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/misc/dvtm) does not build for aarch64 (or armv6l, but I suspect it's due to the same problem).

**To Reproduce**
````
[root@blorp:~]# nix build -f channel:nixos-unstable pkgsCross.aarch64-multiplatform.dvtm
# ...
builder for '/nix/store/65pcmdx1q8r544ksfqdwyfhl19whm4r0-dvtm-0.15-aarch64-unknown-linux-gnu.drv' failed with exit cod
e 2; last 10 log lines:
   1636 |    chdir(cwd);
        |    ^~~~~~~~~~
  CC -o dvtm
  installing
  stripping executable
  installing executable file to /nix/store/9li7bag9s8mwrbvpsnjfw5lkg6629yr5-dvtm-0.15-aarch64-unknown-linux-gnu/bin
  installing manual page to /nix/store/9li7bag9s8mwrbvpsnjfw5lkg6629yr5-dvtm-0.15-aarch64-unknown-linux-gnu/share/man/
man1
  installing terminfo description
  /bin/sh: tic: not found
  make: *** [Makefile:59: install] Error 127
[0 built (1 failed), 54 copied (1046.1 MiB), 208.0 MiB DL]
error: build of '/nix/store/65pcmdx1q8r544ksfqdwyfhl19whm4r0-dvtm-0.15-aarch64-unknown-linux-gnu.drv' failed
````


**Additional context**
Dvtm still builds just fine on x64:

```
[root@blorp:~]# uname -a
Linux blorp 5.4.28 #1-NixOS SMP Wed Mar 25 07:26:00 UTC 2020 x86_64 GNU/Linux
[root@blorp:~]# nix-shell -p dvtm
# ...
[nix-shell@blorp:~]# dvtm -v
dvtm-0.15 © 2007-2016 Marc André Tanner
```
`tic` is apparently part of ncurses, which *is* imported in [dvtm.nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/misc/dvtm), so it should be available in the build. The only probable hint is the patch applied within it (because it has something to do with terminfo), but I can't see where the architecture is making a difference.

(probably) relevant: https://linux.die.net/man/5/terminfo

**Maintainers**
I suspect either @vrthra (the maintainer) or @volth (last editor of the package file) might know what's going on.

**Metadata**
````
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 19.09.2324.3be8b459e0b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2324.3be8b459e0b, nixos-unstable-20.09pre217537.d96bd3394b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83575
