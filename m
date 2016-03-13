From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Remove Python packages from `all-packages.nix`
Date: Sun, 13 Mar 2016 20:45:34 +0000
Message-ID: <13902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13902
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): NixOS / OSX / Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
## Goal

Too often people use Python packages that are in `all-packages.nix` causing all sorts of trouble. Earlier, we moved `callPackage` calls into `python-packages.nix` solving issues like accidentally having packages with different interpreter versions inside a single expression. 

Now I would like to finish that job by removing all Python packages from `all-packages.nix`. Why? For exactly the same reason. Python packages in `all-packages.nix` are using CPython 2.7, and it still happens that these packages are mixed with `python3Packages`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13902
base-commit: 7da494b8ae68c398fc2a18f0f5040679f8d2188f
