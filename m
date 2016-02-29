From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: add a --dry-run flag
Date: Mon, 29 Feb 2016 03:41:17 +0000
Message-ID: <13563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13563
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running nix-prefetch-git without touching the Nix database.

Without this, running nix-prefetch-git in a nix-shell --pure or in a nix-build phase would result in the following error, caused by the nix-store call:

```
Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
```
###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / OSX
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13563
base-commit: 4fb2d16dd626312d77a7d18e094f68eb46a29049
