From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-container: minor fixes
Date: Mon, 10 Feb 2020 14:47:34 +0000
Message-ID: <79736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79736
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

While there are plans to rework the nixos-container infrastructure (#69414) in the long-term, the imperative `nixos-container` tool is pretty helpful to e.g. test new modules in an isolated environment.

This PR fixes two issues that bothered me for quite some time:

* 3909f50990ef2a33828c2b43b89846f718d72ea2 - to avoid inconsistent state in case of a failing eval during `nixos-container create`, the entire state/config is removed in that case (until now you'd still have the `/etc/containers/<name>.conf`, but no running instance which breaks recreation-attempts).

* 7d51c490b58977f725710d839c8f0aefa39947ba - add `--nixos-path` to `nixos-container update` as well. Helpful when hacking e.g. on new modules in a local checkout.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79736
base-commit: c6fa3c201c1ef175ea58f5c0919b39a48a83bb3c
