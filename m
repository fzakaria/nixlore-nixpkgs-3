From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix build of classy prelude yesod and esqueleto
Date: Thu, 02 May 2019 16:57:19 +0000
Message-ID: <60779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60779
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* classy-prelude-yesod: Running haddock fails due to https://github.com/haskell/haddock/issues/979 ; fixed by skipping Haddock
* esqueleto: Tests expect a postgresql instance and Haddock fails because of https://github.com/haskell/haddock/issues/979 ; fix by skipping tests and Haddock

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60779
base-commit: a5a715e6bb3d1f97c3eef2133a6f7787c0305d0a
