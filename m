From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] python37Packages.starlette: 0.13 -> 0.12.9
Date: Tue, 25 Feb 2020 20:59:19 +0000
Message-ID: <81055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81055
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 - Revert Starlette to 0.12.9 as Fastapi requires that specific
   version of Starlette. Fastapi is Starlette's only dependent.

 - Use fetchurl in place of fetchPypi as fetchurl gets all of the
   Starlette test suite, (fetchPypi fails to get any starlette tests)

This changes fixes [Starlette fails](https://hydra.nixos.org/eval/1572384?filter=starlette&compare=1572343&full=#tabs-still-fail) and [Fastapi fails](https://hydra.nixos.org/eval/1572384?filter=fastapi&compare=1572343&full=#tabs-still-fail)

For ZHF: #80379

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81055
base-commit: ae0222c27ed0f9b4c4560c964aa4b16649aec2b5
