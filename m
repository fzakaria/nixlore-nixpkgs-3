From: "talanis85" <talanis85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python.pkgs.pyglet: Fix missing libraries
Date: Fri, 11 Oct 2019 11:43:39 +0000
Message-ID: <70967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70967
X-GitHub-Login: talanis85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the paths for Xext, fontconfig and freetype to the hardcoded library
paths in load_library.

###### Motivation for this change
Pyglet currently throws an exception if one of these libs cannot be found by load_library(). fontconfig and freetype seem to be missing at least since 446ac90e055b40a38cda81987e4170d5b281b574. The Xext dependency was introduced by 24c913778097d8d9b693b3940ef24b0b352f7fba.

###### Things done
Modified postPatch to make load_library find these three libraries.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70967
base-commit: 1739d34904601ce9be8a0dea50ffd3644b81f54b
