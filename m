From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Add Elm 0.18 and update misc Haskell packages.
Date: Thu, 11 Apr 2019 23:45:50 +0000
Message-ID: <59335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59335
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Do not merge. Work in-progress.**

###### Motivation for this change

Add Elm 0.18 (as `elm_0_18`) to the package library. In the past, I used package pinning to use an old commit of this repo to install Elm 0.18. However, upgrading to macOS Mojave caused some regressions in `nixpkgs`. While the necessary fixes were implemented recently in `nixpkgs`, it is no longer possible to pin an older version of `nixpkgs` to use Elm 0.18 on macOS Mojave.

In addition, I ended up encountering several issues with Haskell modules during the build process. This PR includes those fixes as well:

- Update QuickCheck dependency for the Diff Haskell package, as Diff's tests break given an API change beginning with QuickCheck 2.12 (not working as expected, so I updated haskell-modules/configuration-common.nix to ignore Diff's tests).
  - See my inline comment under the "Files Changed" tab.
- Added contravariant dependency to aeson as this is required when compiling with GHC < 8.6.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date.
  - **Note:** I adapted the existing Elm 0.19 Nix code for Elm 0.18. Since it involved modifying script-generated Nix files, I removed the relevant documentation and scripts from the `elm_0_18` directory to avoid confusion and ensure this documentation didn't need to be maintained in two places.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59335
base-commit: 59faac3a10179113b4bce02cae665c9c40e22109
