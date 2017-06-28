From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 09:32:28 +0000
Message-ID: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Pharo for the 6.0 release. This includes a new upstream VM package, with a new build procedure, and separate 32-bit/64-bit variants.

This branch mostly done but with a little work still in progress:

- [x] Create new set of VM packages:
    - [x] `pharo-cog32`: 32-bit VM for legacy `cog` images.
    - [x] `pharo-spur32`: 32-bit VM for Pharo 6 (and late Pharo 5.)
    - [x] `pharo-spur64`: 64-bit VM for Pharo 6 (and late Pharo 5.) Experimental!
    - [x] `pharo`: Multi-VM wrapper that automatically selects a suitable VM based on the image being opened.
- [x] Upgrade `spur` VM to the new OpenSmalltalk version and build process. This is the standard one now.
- [x] Upgrade `spur` VM source to the latest version recommended by upstream.
- [x] Itegrate improvements from #25681.
- [x] Mark `pharo-launcher` as unmaintained. (Seems to require coordinating with upstream developers, who have some multi-VM selection logic on the Smalltalk side, and on reflection I don't have time for this.)

cc @Balletie 

###### Motivation for this change

Support the latest Pharo VM in order to run the latest Pharo images.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26924
base-commit: a6cf6367e2abd9610da804286cc6c439d79717db
