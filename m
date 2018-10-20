From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add support for burp client/server services
Date: Sat, 20 Oct 2018 23:21:20 +0000
Message-ID: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
BURP is currently available in nixpkgs but provides no services

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is a reiteration of #30553 but basing on `unode/nixpkgs:burp` instead of `unode/nixpkgs:master` to avoid accidental mixing of work. Unfortunately GitHub doesn't allow editing the head branch.

~This setup is mostly functional but there is currently a problem with validity of the SSL certificates after pairing - see https://github.com/grke/burp/issues/769.~ If anyone wants to give this a try feedback is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48762
base-commit: e4eed15d8b0af4dfcb8d420c93e039328a968ddd
