From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rstudio: Fix recompilation issue with custom package set
Date: Mon, 01 May 2017 13:52:53 +0000
Message-ID: <25390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25390
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This attempts to fix the issue described at https://github.com/NixOS/nixpkgs/pull/22219#issuecomment-291801133. Any change to the custom packages passed to RStudio causes this to recompile RStudio, which is completely unnecessary and a waste of time.

This rolls back most of my old PR, and instead of trying to make RStudio depend on a custom R version and properly use its packages, it implements something more like `rWrapper` in a new file, `wrapper-rstudio.nix`. It uses the same method of making RStudio use a custom environment, it is just refactored.

Existing configurations with the old `useRPackages` will break, but the new method of configuring a custom RStudio environment is just an analogue of how one configures a custom R environment.

Manual was also updated to conform with this change.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25390
base-commit: 41475012eb69dae640994067f4c22082f06491bb
