From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Wed, 19 Feb 2020 12:01:46 +0000
Message-ID: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Enable us to update Luarocks without breaking neovim as in https://github.com/NixOS/nixpkgs/issues/79870, https://github.com/NixOS/nixpkgs/issues/80704 & https://github.com/NixOS/nixpkgs/issues/81206.
- Make luv's build less hacky, clearer and more maintainable.

###### Things done

- Remove `passthru` of `libluv` which was always too confusing IMO - I think I understand the original motivation behind that but I don't think it's worth the maintenance / confusion burden it introduced.
- Make `luaPackages.compat53` install it's c-api files luv needs in order to build cleanly.
- Tested Neovim builds and runs.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS - **Darwin users please see the `TODO`s I've left**.
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

ccing people involved in https://github.com/NixOS/nixpkgs/issues/79870 :

- @manveru, @rvolosatovs and @Ma27 (Neovim maintainers)
- @teto
- @bjornfor
- @ArdaXi
- @mjlbach
- @jokogr
- @chkno

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80528
base-commit: d4c0e72071d9f792e1f4c463a2b3e223894ada31
