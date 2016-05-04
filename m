From: "lseppala" <lseppala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chefdk: fix build of hitimes on OS X
Date: Wed, 04 May 2016 22:58:43 +0000
Message-ID: <15235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15235
X-GitHub-Login: lseppala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes build of `chefdk` on Darwin (OS X) by adding `CoreServices` to the `hitimes` gem as an optional `buildInput` in the `defaultGemConfig`. [Build has been broken on Hydra since 2016-03-11](https://hydra.nixos.org/job/nixpkgs/trunk/chefdk.x86_64-darwin). This build issue was reproduced locally and fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15235
base-commit: 953bb5e7ca5ca3f30a8bf626fc42f9fef2d2864e
