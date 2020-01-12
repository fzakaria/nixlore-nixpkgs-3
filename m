From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.uchar: don't depend on opaline at runtime
Date: Sun, 12 Jan 2020 07:29:10 +0000
Message-ID: <77544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77544
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Took me a long time to track down why I was having to build 2 OCaml compilers (one for host, one for target) in my project when cross-compiling to musl64 static.

`opaline` is only needed during the install phase so it shouldn't end up in either build inputs. These additions are in line with how `buildDunePackage` installs its packages too:

https://github.com/NixOS/nixpkgs/blob/353ea7f3ebd34a989c30cfa714644b86f1fd50ef/pkgs/build-support/ocaml/dune.nix#L24

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

cc: @vbgl @Zimmi48

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77544
base-commit: 353ea7f3ebd34a989c30cfa714644b86f1fd50ef
