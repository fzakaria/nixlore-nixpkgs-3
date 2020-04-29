From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] staging: revert the binutils bump
Date: Wed, 29 Apr 2020 14:28:18 +0000
Message-ID: <86324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86324
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The binutils bump from 2.33.1 to 2.34 made it necessary to set `ac_cv_func_lchmod=no` for various binaries so they keep running (inside the nix sandbox at least).

This had to be done with coreutils in e30f1e3c80dad49893b7921c393583f3a149bceb as part of https://github.com/NixOS/nixpkgs/pull/85951, but it seems more userland needs fixes, like [rsync](https://github.com/NixOS/nixpkgs/pull/85951#issuecomment-621199816). I manually verified setting `ac_cv_func_lchmod=no` rsync would fix that specific problem, but we don't know what other applications also need fixing, so let's revert this for now until we figured out why binutils causes this behaviour now.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86324
base-commit: e9d83037271b7f9dafeefabd83f8af0cf75e1507
