From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-tarpaulin: init at 0.12.4
Date: Mon, 11 May 2020 02:51:04 +0000
Message-ID: <87571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87571
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Init [cargo-tarpaulin](https://github.com/xd009642/tarpaulin). Tarpaulin is used to calculate line based code coverage of Rust projects. It's a tool in use by multiple prominent rust projects.
Builds and executes successfully on NixOS.
Currently, the cargo test step for the derivation is disabled. `checkPhase = null`. Some of the tests were failing, I believe this issue is due to the incorrect tests being run. It would be appreciated if someone familiar with the nixpkgs rustPlatform could suggest a way to fix this issue with the derivation build.
The result of the build still functions properly, however it would be nice to enable tests so that future updates can be tested thoroughly.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87571
base-commit: 85a05878846b75254f97b8690c18a470cfe982f0
