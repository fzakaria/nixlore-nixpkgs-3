From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Electron: Added support for OS X.
Date: Wed, 19 Oct 2016 17:10:46 +0000
Message-ID: <19696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19696
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to install Electron and Electron-based apps on OS X. (Addresses #19308.)
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Added support for OS X to the Electron package.

For OS X:
1. I download and extract Electron.app
2. put it in `$out/Applications`
3. link the binary to `$out/bin/electron`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19696
base-commit: db6897220684fbabc66ea3ba62497a3333ed4a53
