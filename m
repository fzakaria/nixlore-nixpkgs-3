From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Thu, 28 Mar 2019 21:15:27 +0000
Message-ID: <58504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Have `pkgsStatic.proot.override {enablePython = false;}` compile.

###### Things done

* Let `wafHook` use the vendored waf even if it is not located at `./waf`
* Make `wafHook` ignore `--disable-shared` added by pkgsStatic
* Make `wafHook` add the necessary configure flags for cross compilation transparently
* adapt tdb and talloc to these modifications
* fix cross compilation of proot

###### Things tested

Compilation of `tdb`, `talloc` and `proot` (with python disabled) in `pkgs`, `pkgsStatic` and `pkgsCross.raspberryPi`. `pkgsStatic.tdb` does not work because the waf script can only build a shared library.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @matthewbauer as the author of wafHook.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58504
base-commit: 3517083062d02142ec6bbeca87b82714ce6daf0a
