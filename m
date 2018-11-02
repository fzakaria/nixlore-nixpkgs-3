From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] polybar: nuke reference to stdenv.cc, small clean up
Date: Fri, 02 Nov 2018 01:11:26 +0000
Message-ID: <49622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49622
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1. Get rid of cc-wrapper, binutils and friends from the runtime closure. Only used to show what compiler was used to build the package, not actually needed at runtime.
2. Ensure the standard fixup phase is executed. Could have changed `fixupPhase` to `preFixup` / `postFixup` but `postInstall` felt more appropriate. Can amend / drop this part if needed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Only started using the package so tested very briefly.

/cc maintainer @afldcr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49622
base-commit: 87f97f068e9284da946cac9a6d8d3ce8ca07dbaf
