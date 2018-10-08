From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: fix tunnel forwarding broken in 7.7p1
Date: Mon, 08 Oct 2018 04:41:43 +0000
Message-ID: <48031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48031
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses an upstream patch from https://github.com/openssh/openssh-portable/commit/b81b2d120e9c8a83489e241620843687758925ad

Fixes #48016.

###### Motivation for this change

This should un-break NixOps' encrypted links which are currently broken in 18.09.

###### Things done

I tested the package by installing it with `nix-env -i openssh -f <my-nixpkgs-dir>`, device tunneling works after this. I could not complete `nixos-rebuild switch` because it ate all 6GB of my free disk space (probably wanted to rebuild half the world due to git dependency; it would take too long anyway).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48031
base-commit: 4b1f2fb0b3cecef4666a861516b0f0fc4e530522
