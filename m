From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [WIP] Fix taffybar
Date: Tue, 08 May 2018 19:17:19 +0000
Message-ID: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix taffybar.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This makes all the dependencies for taffybar build but taffybar itself fails with:
```
gcc: error trying to exec '/nix/store/ng5kbr6kmh979qaachifbsbblydrcmqc-gcc-7.3.0/libexec/gcc/x86_64-unknown-linux-gnu/7.3.0/collect2': execv: Argument list too long
```
Not sure how to fix this -- there may be duplicated arguments in `configureFlags` for Cabal, should we filter them somehow? @peti, any ideas?

For testing one can skip https://github.com/NixOS/nixpkgs/pull/40186/commits/76f629ee1def0ba0da8cb4972719ec709d7dd1d0 and https://github.com/NixOS/nixpkgs/pull/40186/commits/7c698dd228c5abb64972fe8a7cbfc94239625668 -- those are mass rebuild changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40186
base-commit: 5bdfe37daf05efeb484edd376016db5d50c536b0
