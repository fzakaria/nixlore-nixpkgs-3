From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Create a keybase-bin nixpkg based on the keybase binary releases
Date: Tue, 01 Aug 2017 04:13:08 +0000
Message-ID: <27825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27825
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current state of Keybase on NixOS isn't quite ideal, in my mind. In order to use all of the components (the CLI, the GUI, and the filesystem), one must install three packages (`keybase`, `kbfs`, and `keybase-gui`. While some might like the separation of components, for those of us who want to use all three components, I feel that it's better to unify under one package. Furthermore, those three existing packages are pinned at an old version (1.0.22), and are missing a few features that the Keybase team has since added.

So, for those who want to install just one (or two) components of Keybase, the original packages still exist. But for those who want the latest releases and all the components, I have added this `keybase-bin` package.

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~ N/A
- [ ] ~~Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~ N/A
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27825
base-commit: f3a54b014ce9cc3bbf2a65ab88291cbc3e3701b6
