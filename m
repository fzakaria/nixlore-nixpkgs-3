From: "thequux" <thequux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Cmake paths patch 1/? (boost, aws-sdk-cpp)
Date: Tue, 14 Apr 2020 22:03:56 +0000
Message-ID: <85254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85254
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many packages generate CMake configuration files that try to figure out the paths to include and library directories from the location of the CMake file; this breaks in NixOS derivations with a `dev` output because the CMake package gets installed to `$out/lib/cmake`, but then gets moved into the `dev` output by the `_multioutDevs` fixup hook.

This needs to be fixed on a case-by-case basis, because this usually involves custom logic. So far, I've fixed boost (>= 1.70; before that, it didn't install cmake files as far as I can tell) and aws-sdk-cpp.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (I hoped Hydra would do that for me)
- [ ] Tested execution of all binary files (usually in `./result/bin/`) (no binaries, only libraries, and they should be unaffected)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
     (within 10KiB for both)
- [x] Ensured that relevant documentation is up to date (I couldn't find any)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85254
base-commit: e27369fbe667c9a295ae7e7b348db929b1438908
