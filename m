From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] f2fs-tools: fix cross compilation
Date: Thu, 29 Nov 2018 02:15:12 +0000
Message-ID: <51204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51204
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes:
```
 8469 configuring
 8470 fixing libtool script ./build-aux/ltmain.sh
 8471 configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/hqz4nqa2gpmhh57zwqyidgvxdxcncz5l-f2fs-tools-1.11.0-armv7l-unknown-linux-gnueabihf --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnuea\
      bihf
 8472 checking for .git... configure: error: cannot check for file existence when cross compiling
 8473 builder for '/nix/store/sp97qpr6qy1mvr05149nd9lb66zsqdy2-f2fs-tools-1.11.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
 8474 error: build of '/nix/store/sp97qpr6qy1mvr05149nd9lb66zsqdy2-f2fs-tools-1.11.0-armv7l-unknown-linux-gnueabihf.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have disabled an autoconf macro that inserts tool date from git. This doesn't implicate any source code change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51204
base-commit: ed71691a810db74ef1d5697246bc3c5c9c707e00
