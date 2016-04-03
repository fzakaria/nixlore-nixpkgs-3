From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] steam-run: add derivation
Date: Sun, 03 Apr 2016 01:37:02 +0000
Message-ID: <14413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14413
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This adds a new `steam-run` script, which gives one ability to run something with our assembled Steam Runtime in environment. This should come very handy for all kinds of games downloaded from various places (GOG, for example). Steam Runtime is the _de facto_ expected Linux userspace for commercial games, so this should make running them much more easy.

Example:

```
> steam-run ./run-game.sh
```

This also makes hopefully small but incompatible change to `userFHSEnv`, renaming `importMeta` argument to `meta` (a more standard name). `userFHSEnv` is mostly an internal function used by `buildFHSUserEnv`, so this should not be a problem.

Merging this in few days unless there are any remarks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14413
base-commit: a0442016dbf30fb3bb57121abdc58bf5875ef704
