From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Mingw_w64 fix to get cross-compilation working again
Date: Fri, 29 Dec 2017 14:45:17 +0000
Message-ID: <33167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33167
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These gets cross compilation for win64 targets using mingw32-w64 working again. Includes PR #33110 .

Key change is to disable hardening when compiling windows.mingw_w64 . Also enable ssp and shared for the final cross compilation GCC so that final version can work with normal hardening flags.

Tested using:

`nix-build /home/bnikolic/oss/nixpkgs -I /home/bnikolic/oss/ -A bzip2 --arg crossSystem '(import <nixpkgs/lib>).systems.examples.mingwW64' -j 10 --cores 50 --show-trace -K -k      `

Needs more testing but hopefully  a good starting point

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33167
base-commit: 56518ff5ac232b41a96f3c191103e309309cbe9e
