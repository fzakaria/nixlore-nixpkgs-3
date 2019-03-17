From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libmodbus: fix for cross compilation
Date: Sun, 17 Mar 2019 18:26:21 +0000
Message-ID: <57824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57824
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently:
```
$ nix build -f channel:nixpkgs-unstable pkgsCross.armv7l-hf-multiplatform.libmodbus

builder for '/nix/store/ps48zagkkjv1l58yy2hrvnxf5bxvf0rw-libmodbus-3.1.4-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2; last 10 log lines:
  Making all in tests
  make  all-am
    CC       bandwidth-server-one.o
    CCLD     bandwidth-server-one
  /nix/store/4dn67dzxlwmglqx9xx75sckrwqzw32cp-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv7l-unknown-linux-gnueabihf-ld: ../src/.libs/libmodbus.so: undefined reference to `rpl_malloc'
  collect2: error: ld returned 1 exit status
  make[3]: *** [Makefile:644: bandwidth-server-one] Error 1
  make[2]: *** [Makefile:580: all] Error 2
  make[1]: *** [Makefile:499: all-recursive] Error 1
  make: *** [Makefile:385: all] Error 2
```
this seems related: https://github.com/stephane/libmodbus/issues/297

setting these variables fixing this error, even though it looks ugly.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57824
base-commit: 9e693a074d0c725f575742d7b2b7318cc7ec6dee
