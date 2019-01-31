From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Thu, 31 Jan 2019 06:40:31 +0000
Message-ID: <54978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Extracted from https://github.com/NixOS/nixpkgs/pull/33903.

This adds an infrastructure to generate packages (from the whitelist maintainers/scripts/luarocks-packages.csv) from luarocks.org. It supports both the src.rock and rockspec format through the utility luarocks-nix (a fork of luarocks that adds a `nix` command). The infra is inspired by nixpkgs's haskell infra.

Running `maintainers/scripts/update-luarocks-packages` will update the content of `pkgs/development/lua-modules/generated-packages.nix`

The generated packages can't be added to lua environments yet because for ease of reviewing etc. I used a separate buildLuarocksPackage function but once this is merged, I will make all lua packages use the same buildLuaPackages function. For now, one can test for instance via
`NIX_PATH="nixpkgs=/home/teto/nixpkgs2:$NIX_PATH" nix-shell -p lua5_3.pkgs.busted`

I marked this Work In Progress because I still need to cleanup the wrap.sh script. I am looking for feedback on the rest though.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54978
base-commit: 76c0ebc710de75ec0aa9687678404a5851b228bf
