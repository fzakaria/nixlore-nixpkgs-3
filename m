From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs25pre: call autogen.sh before configuring
Date: Mon, 04 Apr 2016 09:45:51 +0000
Message-ID: <14438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14438
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trivial patch to call `autogen.sh` prior to configuring. Otherwise, the `configure` script is missing and the builder calls `make` directly, which then uses the `GNUmakefile` from the source tree. That file in turn calls `autogen.sh` without `--prefix`, so the install phase fails.

It's still necessary to override the derivation with `doCheck = false` due to #13573.
###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @chaoflow @lovek323 @peti @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14438
base-commit: bcc8e0ca1e48747cc54cc7c50fbd50bb341d2f89
