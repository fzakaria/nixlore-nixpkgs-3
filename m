From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freetype: Remove unnecessary `--disable-static`.
Date: Sat, 17 Aug 2019 16:08:21 +0000
Message-ID: <66763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66763
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The true-by-default `dontDisableStatic` already takes care of it.

Fixes freetype not being overridable to have static libs.

This is the most pressing one of the fixes in #66759 (which is for `staging`, this is for `master`), because man GUI apps require `freetype` so it's a big blocker for statically linking them when `dontDisableStatic` doesn't work due to the hardcode.

Found via https://github.com/nh2/static-haskell-nix/issues/47.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @ttuegel

cc @matthewbauer @dtzWill @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66763
base-commit: 8c76de9b1645580257233ec3befbac58bfa718c6
