From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10
Date: Fri, 20 Mar 2020 06:55:56 +0000
Message-ID: <82979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82979
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bioconductor packages are out of date by over a year. Want to build bioinformatics environments without relying on conda.

###### Things done

- followed instructions from the nix documentation.
- updated the *-packages.nix files in `r-modules/` Added 27 workflows packages from bioconductor and updated the machinery to track them.
- ran `nix-build test-evaluation.nix --dry-run`. Succeeds on linux, fails on darwin.
- Edited many of the customizations in `r-modules/default.nix`.
- Removed defunct packages.
- Added a test suite that I ran manually in r-modules/test-package-build.nix Tested an environment that uses rstudio and a number of packages. The tested packages all build, except for a few that are now marked as broken.

This PR probably supersedes #81307, except it does *not*  bump R from 3.6.3 to 3.6.3

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82979
base-commit: dcda17d856ac74b0061669954e36b00ed5e51ec1
