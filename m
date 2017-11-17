From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Harden ssh config defaults and remove old host key support
Date: Fri, 17 Nov 2017 04:38:04 +0000
Message-ID: <31763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31763
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To better harden the SSH service by default. This was originally mentioned by @jpierre03 here: https://github.com/NixOS/nixpkgs/issues/20161#issuecomment-274335279 -- I'm just looking to get the ball rolling.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Things to note

This breaks backward compatibility with anyone using `supportOldHostKeys`. If people want that, I think `extraConfig` will do the trick.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31763
base-commit: ac470a67f853eba337a16b838bcba90d0bcdb2b1
