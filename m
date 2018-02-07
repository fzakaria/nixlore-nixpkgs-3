From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rstudio: 1.1.414 -> 1.1.423
Date: Wed, 07 Feb 2018 18:17:01 +0000
Message-ID: <34709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34709
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #34606 , the version number display issue.
Also update the package version.

###### Things done

* Use `${ginSrc}` instead of `$ginSrc` in the script, where `ginSrc` is a key defined in a set, which is the argument of `mkDerivation`. Not sure if this modification is good or not.
* Use `hunspellDictionaries = with stdenv.lib; filter isDerivation (attrValues hunspellDicts);` instead of simple `hunspellDictionaries = builtins.attrValues hunspellDicts` because I found that besides derivations, there is a boolean attribute in `hunspellDicts`.
* Remove `rmarkdownSrc` and `rsconnectSrc` because they are no longer bundled with rstudio. (https://github.com/rstudio/rstudio/commit/3198140bd693725551fd9992cc44a2bf89c6cc51#diff-a5cf8527025032071e38a684d4b25d01)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34709
base-commit: 93aa83deb4923a2362814d952495aeab3ec49288
