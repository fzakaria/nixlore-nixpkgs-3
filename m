From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sonic-pi: 2.8.0 -> 2.9.0
Date: Fri, 04 Mar 2016 14:23:20 +0000
Message-ID: <13674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13674
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm mainly submitting this because it was failing to compile on an unrelated change. Now it compiles but segfaults during execution.

If nobody is interested to finish the work I think that we should remove the package as it's also installing a whole lot of things under the root of the derivation and probably never actually worked seeing how it was packaged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13674
base-commit: e2372a4183409920050771e7dc527ca031f05144
