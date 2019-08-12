From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nginx: fix failure to serve on aliases with regex captures
Date: Mon, 12 Aug 2019 14:57:18 +0000
Message-ID: <66532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It turns out the [previous patch](https://github.com/NixOS/nixpkgs/pull/48337) did not take in consideration that you could do `alias a/$1/b`. This means `realpath` would return `NULL` on this and nginx would return a 500 error instead.

###### Things done

This PR does the following:
- add a test for this case
- use the actual file path instead of the configured root dir, so symlinks to outside of the nix store work as expected
- do not throw out the whole http request if `realpath` returns `NULL`

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @edef1c @yegortimoshenko @aszlig @grahamc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66532
base-commit: 930659b10bc7c875fd49b1cdae21a631b429c25a
