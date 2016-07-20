From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] badPath: resolve path before check
Date: Wed, 20 Jul 2016 22:43:54 +0000
Message-ID: <17132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17132
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The issue was raised at https://github.com/NixOS/nixpkgs/issues/8676:
paths like `//tmp/...` are reported as bad and paths like
`/tmp/../bin/` are reported as good.

Note that I have implemented the simplest solution and haven't thought much.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17132
base-commit: d936272b79ec12b84ba3b03b6bdde6e390e835a9
