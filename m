From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nano-2.6.3 fails to build on OS X ("undeclared identifier 'TIOCLINUX'")
Date: Fri, 19 Aug 2016 05:04:45 +0000
Message-ID: <17835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17835
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `nano-2.6.3` package fails to build on OS X. (`nano-2.6.2` worked fine.)

Here's the compile error (I can post the full output if needed):

```
clang -DHAVE_CONFIG_H -I. -I..  -DLOCALEDIR=\"/nix/store/h1afxzyfxh7xc8b0scvq831s1yapczgm-nano-2.6.3/share/locale\" -DSYSCONFDIR=\"/etc\" -I/nix/store/gmb9mxkm5mqfnhlav16rx5x7wf070qqf-ncurses-5.9-dev/include/ncursesw -I/nix/store/gmb9mxkm5mqfnhlav16rx5x7wf070qqf-ncurses-5.9-dev/include   -g -O2 -Wall -c -o winio.o winio.c
winio.c:513:15: error: use of undeclared identifier 'TIOCLINUX'
        if (ioctl(0, TIOCLINUX, &modifiers) >= 0 && (modifiers & 0x04)) {
                     ^
1 error generated.
make[2]: *** [Makefile:427: winio.o] Error 1
make[2]: Leaving directory '/private/var/folders/my/71d693qj5szdm986z1wj06krlrw5ms/T/nix-build-nano-2.6.3.drv-0/nano-2.6.3/src'
make[1]: *** [Makefile:405: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/my/71d693qj5szdm986z1wj06krlrw5ms/T/nix-build-nano-2.6.3.drv-0/nano-2.6.3'
make: *** [Makefile:344: all] Error 2
builder for ‘/nix/store/7ab97a0vc332msl3kavhpcss245f0fv9-nano-2.6.3.drv’ failed with exit code 2
error: build of ‘/nix/store/7ab97a0vc332msl3kavhpcss245f0fv9-nano-2.6.3.drv’ failed
```
### Steps to reproduce

From the latest `nixpkgs-unstable` channel, on OS X:

```
nix-env -i nano
```
## Technical details
- System: OS X 10.11.4
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre88626.1db8403

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17835
