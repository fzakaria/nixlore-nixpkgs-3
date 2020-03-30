From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tdesktop: 1.9.21 -> 2.0.1
Date: Mon, 30 Mar 2020 16:52:27 +0000
Message-ID: <83790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83790
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It was usable without any issues so far, but unfortunately there seem to be a few regressions behind the scene. At least some errors are printed to the console.

X11:
```
error: : cannot open
error: : cannot open
error: : cannot open
```
Wayland (unfortunately it deterministically segfaults after exiting):
```
error: : cannot open
error: : cannot open
error: : cannot open
Using the 'xdg-shell' shell integration
Segmentation fault (core dumped)
```
It's also possible that the first launch on Wayland always results in a frozen telegram-desktop, but at least it works after closing the window and launching it again...

Strace reveals the following:
```
14322 statx(26, "", AT_STATX_SYNC_AS_STAT|AT_EMPTY_PATH, STATX_ALL,  <unfinished ...>
14316 openat(AT_FDCWD, ".hz", O_RDONLY <unfinished ...>
14338 access("/nix/store/kp60cyq5iig35gzp7l2pr0ilxxa4m919-bash-interactive-4.4-p23/lib/qt-5.12.7/plugins/bearer/.", F_OK <unfinished ...>
14321 <... statx resumed>{stx_mask=STATX_ALL, stx_attributes=0, stx_mode=S_IFREG|0644, stx_size=4868, ...}) = 0
14316 <... openat resumed>)             = -1 ENOENT (No such file or directory)
14338 <... access resumed>)             = -1 ENOENT (No such file or directory)
14322 <... statx resumed>{stx_mask=STATX_ALL, stx_attributes=0, stx_mode=S_IFREG|0644, stx_size=51588, ...}) = 0
14316 write(2, "error: : cannot open\n", 21 <unfinished ...>
14338 access("/nix/store/mwfy3ihfydvrjmsimbd2kkr20n9abqsv-patchelf-0.9/lib/qt-5.12.7/plugins/bearer/.", F_OK <unfinished ...>
14321 lseek(25, 4, SEEK_SET <unfinished ...>
14338 <... access resumed>)             = -1 ENOENT (No such file or directory)
14322 lseek(26, 4, SEEK_SET <unfinished ...>
14316 <... write resumed>)              = 21
14321 <... lseek resumed>)              = 4
14322 <... lseek resumed>)              = 4
14316 openat(AT_FDCWD, "", O_RDONLY <unfinished ...>
14321 read(25,  <unfinished ...>
14316 <... openat resumed>)             = -1 ENOENT (No such file or directory)
14338 access("/nix/store/1wb31gzrjw055xl6d3igzj1gnajzlwbk-gcc-wrapper-9.2.0/lib/qt-5.12.7/plugins/bearer/.", F_OK <unfinished ...>
14316 openat(AT_FDCWD, ".hz", O_RDONLY <unfinished ...>
14321 <... read resumed>"\315r-\202\330\206f&\352\367\215\2\20\307\373\263r\223o\324\225\257GL\311n\35\373,sw\212"..., 16384) = 4864
14316 <... openat resumed>)             = -1 ENOENT (No such file or directory)
14338 <... access resumed>)             = -1 ENOENT (No such file or directory)
14316 write(2, "error: : cannot open\n", 21 <unfinished ...>
14321 read(25,  <unfinished ...>
14316 <... write resumed>)              = 21
14338 access("/nix/store/gh9a48qcwzw588vy4w72w93kad0mhhi8-gcc-9.2.0/lib/qt-5.12.7/plugins/bearer/.", F_OK <unfinished ...>
14321 <... read resumed>"", 11520)      = 0
14338 <... access resumed>)             = -1 ENOENT (No such file or directory)
14321 statx(25, "", AT_STATX_SYNC_AS_STAT|AT_EMPTY_PATH, STATX_ALL,  <unfinished ...>
14338 access("/nix/store/c2lx3lsqp0y5kwvwkqma8iihc7xjj1m8-glibc-2.30-bin/lib/qt-5.12.7/plugins/bearer/.", F_OK <unfinished ...>
14316 openat(AT_FDCWD, "", O_RDONLY <unfinished ...>
14321 <... statx resumed>{stx_mask=STATX_ALL, stx_attributes=0, stx_mode=S_IFREG|0644, stx_size=4868, ...}) = 0
14316 <... openat resumed>)             = -1 ENOENT (No such file or directory)
14338 <... access resumed>)             = -1 ENOENT (No such file or directory)
14316 openat(AT_FDCWD, ".hz", O_RDONLY <unfinished ...>
14321 futex(0x357d674, FUTEX_WAKE_PRIVATE, 1 <unfinished ...>
14316 <... openat resumed>)             = -1 ENOENT (No such file or directory)
14338 access("/nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/lib/qt-5.12.7/plugins/bearer/.", F_OK <unfinished ...>
14321 <... futex resumed>)              = 1
14320 <... futex resumed>)              = 0
14316 write(2, "error: : cannot open\n", 21 <unfinished ...>
14338 <... access resumed>)             = -1 ENOENT (No such file or directory)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83790
base-commit: c392d705181cf3677d1326351bf361354a65e52f
