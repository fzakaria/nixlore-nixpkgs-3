From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make pkgs.nixos and pkgs.nixosTest pure wrt NIXOS_EXTRA_MODULE_PATH
Date: Mon, 10 Dec 2018 22:30:58 +0000
Message-ID: <51852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51852
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Includes #51850

This avoids the `NIXOS_EXTRA_MODULE_PATH` impurity in NixOS when
Nixpkgs is invoked 'purely' via `pkgs/top-level/default.nix`, but
passed the impurity along if invoked impurely via `/default.nix`
or `pkgs/top-level/impure.nix`.

`pkgs.nixosTests` remains impure by necessity until a possible future
optimization that will make it call `pkgs.nixosTest`, therefore
inheriting its behavior.

This duplicates the default in a number of places because these files are potentially public interfaces.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date (NIXOS_EXTRA_MODULE_PATH has minimal documentation in NixOS manual which remains correct)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51852
base-commit: 86344b3a52b1f91f497ee171a6f7263552536fc4
