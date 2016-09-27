From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dockerTools: add docs to docker build functions
Date: Tue, 27 Sep 2016 23:48:39 +0000
Message-ID: <19024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19024
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current docker functionality is useful but dense in content while sparse in documentation. This adds documentation and a few stylistic improvements. In addition, it fixes a shortcoming which is the hard-coding of the `/nix/store` store directory, replacing it with a parameter.

There's more that could be done on this front, especially higher-level documentation, but it's a little better than it was before I feel. 
###### Things done
- Added documentation
- A few stylistic tweaks (indentation etc)
- Ability to set the nix store directory to support non-standard nix store prefixes
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19024
base-commit: 0b3af01036e0dc319a1cb4690ced353f76adf3dc
