From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] wip: goPackages.gx and gx-go
Date: Thu, 02 Jun 2016 00:11:49 +0000
Message-ID: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

IPFS now builds using this.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I didn't test with an actual ipfs daemon running yet because it wants v0.4+, which is not in nixpkgs yet. Also, ipfs now uses this to build.

gx-go is still missing.

What are the odds we can get fetchipfs into nixpkgs?

edit: 

updated cli-go to the last version before a name change (it will some extra fixing to update to latest).

gx now has a argument that adds helpers (like gx-go) to its PATH, but I couldn't get it work yet. Help appreciated. It seems override does not work for go packages or something.

gx-go depends on gx, so there needs to be both a helper-less gx and a gx with gx-go as a dependency.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15914
base-commit: e05dd52f3dc7c6a1c7d629ae5d68d24bfabaafa5
