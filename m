From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pixman: remove legacy patches
Date: Mon, 29 Feb 2016 18:38:40 +0000
Message-ID: <13579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13579
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): OSX
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

After commit e5bd913ea5a6ec30df3af58e677954a05d2785f1, `pixman` no longer builds on darwin since a patch no longer applies.

Said patch had been introduced in 0bfce5bb4a61de3df465b6fc4ca37c88c622ab3d by @gridaphobe.

I think that this patch is no longer needed. At least, removing it fixes the build and I then could successfully build (and run) some programs that depend on `pixman`.

I kept the line `patches = [];` to avoid a mass-rebuild on non-darwin platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13579
base-commit: cd897f657c28fafe9b018feb25ef5f2dbf691e48
