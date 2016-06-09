From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Rework grsecurity support
Date: Thu, 09 Jun 2016 23:36:22 +0000
Message-ID: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make grsecurity easier to use on NixOS: reduce the number of options and tune for desktop use, with minimal configuration.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm at a point where I spend more time fixing merge conflicts than adding features, so probably a good time to propose it. See commits for details. I've tested this quite extensively, but it's a bit "opinionated", I guess, so may not be to everyone's tastes.

I've drafted a chapter on configuration & some release notes, but will tinker some more with them before integration.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16107
base-commit: 3123c7df37ac2fa69bc3fa4c561ac94d529d2fc5
