From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fuse3: 3.1.1 -> 3.2.0
Date: Fri, 22 Sep 2017 00:22:20 +0000
Message-ID: <29655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29655
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open questions:
- [x] drop the dependency on `udev` (seems only relevant for `udevrulesdir` which we don't need anyway)?
```
udev = dependency('udev')
udevrulesdir = join_paths(udev.get_pkgconfig_variable('udevdir'), 'rules.d')
```
- [x] UTF-8 support? Meson throws a warning but it shouldn't cause any problems ([Debian discussion](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=873831)).
  - Shouldn't be relevant for this PR (should be changed for meson/stdenv).

FYI:
- File list diff:
```
--- /nix/store/nbd7vdqc8bdy6g2flzpmf2ygpwcw0bn1-fuse-3.1.1
+++ /nix/store/rh4cxwhd1ga9yxmnh9nmyjzz281j3w72-fuse-3.2.0
├── file list
│ @@ -1,26 +1,27 @@
│  bin
│  bin/fusermount3
│  bin/mount.fuse
│  etc
│ +etc/init.d
│ +etc/init.d/fuse3
│  etc/udev
│  etc/udev/rules.d
│  etc/udev/rules.d/99-fuse.rules
│  include
│  include/fuse3
│  include/fuse3/cuse_lowlevel.h
│  include/fuse3/fuse.h
│  include/fuse3/fuse_common.h
│  include/fuse3/fuse_lowlevel.h
│  include/fuse3/fuse_opt.h
│  lib
│ -lib/libfuse3.la
│  lib/libfuse3.so
│  lib/libfuse3.so.3
│ -lib/libfuse3.so.3.1.1
│ +lib/libfuse3.so.3.2.0
│  lib/pkgconfig
│  lib/pkgconfig/fuse3.pc
│  sbin
│  share
│  share/man
│  share/man/man1
│  share/man/man1/fusermount3.1.gz
```
- Date from `install_man`:
```
├── share
│ ├── man
│ │ ├── man1
│ │ │ ├── fusermount3.1.gz
│ │ │ │ ├── metadata
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ -gzip compressed data, from Unix
│ │ │ │ │ +gzip compressed data, last modified: Thu Sep 21 21:58:10 2017, max compression
│ │ ├── man8
│ │ │ ├── mount.fuse.8.gz
│ │ │ │ ├── metadata
│ │ │ │ │ @@ -1 +1 @@
│ │ │ │ │ -gzip compressed data, from Unix
│ │ │ │ │ +gzip compressed data, last modified: Thu Sep 21 21:58:10 2017, max compression
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29655
base-commit: 18ee8068110e5902492ed4759157a16ceee00dca
