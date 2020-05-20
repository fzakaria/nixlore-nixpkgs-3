From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/8]_ocamlPackages.mirage-crypto_0.6.2_=E2=86=92_0.7.0_a?= =?utf-8?q?nd_updated/new_dependencies?=
Date: Wed, 20 May 2020 23:13:27 +0000
Message-ID: <88467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88467
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New mirage-crypto release.

###### Things done

* Removed `cpuAcceleration` argument of `mirage-crypto` (now acceleration support is checked at runtime and the compile time switch has been removed as it is obsolete now)
* Packaged new dependency `mirage-unix` and the new packages it requires:
  * `io-page-unix` (also updated `io-page`)
  * `mirage-runtime` (added in mirage-subfolder in case we want to package the other packages of that repository)
  * `functoria-runtime` (also updated `functoria`)
* Updated `eqaf`, since build fails with 0.6 (0.7 also introduces tests which require `crowbar`, I'll work on packaging `crowbar` in the near future)

Sorry for the big PR, unfortunately more or less required due to the big changes in the release.

cc @vbgl

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/88467
base-commit: 9dfcff3a1c98bf4b0b3366fe1e02893e01d48da5
