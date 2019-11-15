From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.llvm-hs: fix build on darwin
Date: Fri, 15 Nov 2019 01:26:53 +0000
Message-ID: <73434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73434
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`llvm-hs` is broken on darwin.  This PR fixes it.

There is a thread on discourse where I investigated why it was broken:

https://discourse.nixos.org/t/how-to-get-llvm-hs-building-on-macosx-in-nixpkgs/4780

@ElvishJerricco suggested a simple fix, and in trying it I came up with something relatively simple that worked.

###### Motivation for this change

llvm-hs's Setup.hs file tries to add the `lib/` directory from LLVM8 to the `DYLD_LIBRARY_PATH` environment variable.  This messes up clang when called from GHC, probably because clang is version 7, but we are using LLVM8.

This PR patches the `Setup.hs` file to not modify the `DYLD_LIBRARY_PATH` environment variable.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73434
base-commit: c673dae1e33b9a12d9b6844a09824acfd9d5238d
