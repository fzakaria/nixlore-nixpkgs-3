From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elmPackages: Refactor `lib` and expression for related packages
Date: Wed, 15 Apr 2020 19:40:34 +0000
Message-ID: <85324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactoring `elmPackages.lib` and related packages:

- `elmPackages.coverage` - now reuses new lib function to patch npm instalation of elm
- `elmPacages.create-elm-app` - same as above + there is a fix for bug where elm-create-app tries to download elm binary when certain command is run (which fails due to read only FS)

**I recomend looking at [new file](https://github.com/NixOS/nixpkgs/blob/858dd35deadbecc8e1713d5fe2ac9c92ed6fbbf1/pkgs/development/compilers/elm/default.nix#L74-L117) for review (diff is a bit hard to read)**

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85324
base-commit: 64cf1e79dd77378046bf802e84c432ccf205a62f
