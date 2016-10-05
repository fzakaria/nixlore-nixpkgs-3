From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.tornado: 4.4.1 -> 4.4.2
Date: Wed, 05 Oct 2016 14:50:03 +0000
Message-ID: <19260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19260
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This minor release [include a security fix](http://www.tornadoweb.org/en/stable/releases/v4.4.2.html). It should probably be backported to `release-16.09`.

Several packages fail to pass nox-review, but I also fail to build them on master.
- `python35Packages.librosa` 
- `ihaskell`
- `python35Packages.buttersink`
- `python35Packages.Pweave`
- `python35Packages.scikitimage`
- `python27Packages.mitmproxy`
- `python35Packages.oger`
- `python27Packages.thumbor`
- `python35Packages.locustio`
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19260
base-commit: 78b5ce35ce26c3d71c43c6bd4dec6f3269c5bafc
