From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flexget: 2.17.14 -> 2.17.20
Date: Sat, 22 Dec 2018 14:36:14 +0000
Message-ID: <52681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes #52529

I have removed some entries from `propagatedBuildInputs` that can't be found in https://github.com/Flexget/Flexget/blob/2.17.20/requirements.in. However, I'm not sure whether they're just some optional requirements and should be added back.

The `delugeSupport` argument has been removed as deluge support is handled by the `deluge-client` library which we can always install.

I did not test this thoroughly because I'm not a Flexget user. Feel free to do so in my place.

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
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @sjau

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52681
base-commit: db5399b18834397a18552679d6e934968b558d0b
