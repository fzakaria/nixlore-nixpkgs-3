From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Declare several versions of OCamlformat
Date: Sun, 24 May 2020 18:19:24 +0000
Message-ID: <88799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

OCamlformat is still a bit unstable and it's common to work on several
projects that each use a different version.

###### Things done

An attribute is added for each version, `ocamlformat` is set to the lastest
version (as before). I didn't add older than 0.11.0 because they were never
added to nixpkgs, except for 0.8 which is too old.

The second commit is unrelated and adds a missing dependency on base. I think this may help
debugging build failures when upgrading dependencies in the future.

The script I used to check that they all build:
```sh
exec 2>/dev/null
nix-shell -I nixpkgs=./. -p ocamlformat_0_11_0 --run 'ocamlformat --version'
nix-shell -I nixpkgs=./. -p ocamlformat_0_12 --run 'ocamlformat --version'
nix-shell -I nixpkgs=./. -p ocamlformat_0_13_0 --run 'ocamlformat --version'
nix-shell -I nixpkgs=./. -p ocamlformat_0_14_0 --run 'ocamlformat --version'
nix-shell -I nixpkgs=./. -p ocamlformat_0_14_1 --run 'ocamlformat --version'
nix-shell -I nixpkgs=./. -p ocamlformat_0_14_2 --run 'ocamlformat --version'
```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88799
base-commit: 5096b51667dfa837d7253a3a5b7ac2b8ce8551a3
