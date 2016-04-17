From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bootstrap-tools-linux: Qualify packages with multiple outputs
Date: Sun, 17 Apr 2016 22:13:39 +0000
Message-ID: <14792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14792
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`) **(only tests)**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Builds using `nix-build . -A stdenvBootstrapTools.x86_64-linux`

---

Fails currently on [Hydra](http://hydra.nixos.org/build/34463800).
I added the output selector for every package with multiple outputs, not only for gcc/glib where it was missing.

The tests kept failing because of tar being built with acl and neither libacl nor libattr is copied. So I added a minimal tar version without acl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14792
base-commit: fbf36c510857aef75ba7bd80fc20fc68111ae496
