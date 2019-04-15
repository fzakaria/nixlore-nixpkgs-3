From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Mon, 15 Apr 2019 11:28:39 +0000
Message-ID: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently build-fhs-userenv uses `LD_LIBRARY_PATH` to instruct the dynamic linker to look at `/usr/lib`. This is necessary since nix explicitly forbids its dynamic linker to look in that default location.

This doesn't perfectly emulate the "normal" behaviour however, since `LD_LIBRARY_PATH` has precedence over a binaries own `runpath`. In contrast, the default directories (`/usr/lib`) are normally checked *after* the `runpath`.

This can lead to confusing bugs when system libraries are preferred over `runpath` in self compiled binaries.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59595
base-commit: 25ebfe22e901017fe863a0a8ea824c790dbce125
