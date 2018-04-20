From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] pijul: 0.8.0 -> 0.10.0
Date: Fri, 20 Apr 2018 22:23:38 +0000
Message-ID: <39287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39287
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Pijul 0.10.0 is now available [on crates.io](https://crates.io/crates/pijul), which seems to be the only way to fetch it for now. This is WIP because it <s>includes a hack to build the binary from the crate (which doesn't include a Cargo.lock, so the hash might change with future builds)</s> fixed with third commit, still includes little `postFetch` hack to inject Cargo.lock file though.

I will update this PR when Pijul 0.10.0 is available from their [download page](https://pijul.org/downloads/), such that the hack can be removed and this PR be merged.

I provide this PR now for people that wanna try out Pijul with nest.pijul.org (which now requires 0.10.0 to work I believe).

Related is https://github.com/NixOS/nixpkgs/pull/35225

Ping @P-E-Meunier @grahamc @Ralith @lheckemann @Ekleog

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39287
base-commit: d9e6d74848b2d00cd7a6a505b3868e06e8ba4cd5
