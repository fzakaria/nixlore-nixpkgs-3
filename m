From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome3: only maintain single GNOME 3 package set
Date: Thu, 14 Sep 2017 21:12:57 +0000
Message-ID: <29397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
GNOME 3 was split into 3.10 and 3.12 in #2694. Unfortunately, we barely have the resources to update a single version of GNOME. Maintaining multiple versions just does not make sense. Additionally, it makes viewing history using most Git tools bothersome.

###### Things done
I renamed `pkgs/desktops/gnome-3/3.24` to `pkgs/desktops/gnome-3`, removed
the config variable for choosing packageset (`environment.gnome3.packageSet`), and removed the `gnome3_24` derivation from `all-packages.nix`. On top of that, I modified the maintainer script not to require the directory path.

Closes: #29329

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

##### Follow-ups
* Maintainer script can be updated to pick up any version of a package available on FTP.
---

cc @teh @vcunat @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29397
base-commit: 1b71376cf2c2e73ea4760da4beb71f7b8037c443
