From: "santiagoalvarez" <santiagoalvarez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tbb: adds better CMake support
Date: Mon, 07 Oct 2019 10:31:53 +0000
Message-ID: <70606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70606
X-GitHub-Login: santiagoalvarez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a FindTBB.cmake file that should help using TBB
in projects that already use CMake to find dependencies

###### Motivation for this change

TBB is usually not findable by CMake, this makes it so that CMake based packages can more easily find tbb

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @thoughtpolice @DIzFer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70606
base-commit: e831ebce93833446ff967986af7948c50f598bfe
