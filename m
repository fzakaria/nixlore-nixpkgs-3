From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] oracle-instantclient: simplify a lot, use autoPatchelfHook
Date: Tue, 22 May 2018 00:07:00 +0000
Message-ID: <40900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40900
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
After fixing some things in `oracle-instantclient` for #40688, the expression still was very messy.

I did some refactoring of the build phase, and thanks to `autoPatchelfHook` we can get rid of all the manual `patchelf`ing, turning the expression a lot cleaner.

As now everything is much more maintainable, I'm happy with adding myself as one :-)

Tested connecting to an oracle database through `python3Packages.sqlalchemy` and `python3Packages.cx_oracle`, plus executing the `sqlplus` binary.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40900
base-commit: ed8267495423052600abc1bb4865be7fc9921f48
