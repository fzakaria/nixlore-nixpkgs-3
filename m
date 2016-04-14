From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libressl: enable multiple outputs
Date: Thu, 14 Apr 2016 21:48:51 +0000
Message-ID: <14708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14708
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I set `openssl = pkgs.libressl_2_3` in my `packageOverrides`, and this broke after `closure-size` was merged in. However, thanks to great work by @vcunat, the fix (providing multiple outputs to match openssl) is super simple :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14708
base-commit: 0876c2f4ac96b902285642144bcd4408aa57f511
