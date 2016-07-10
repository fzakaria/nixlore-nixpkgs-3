From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fix Spidermonkey builds (on ARM)
Date: Sun, 10 Jul 2016 23:02:09 +0000
Message-ID: <16850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16850
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This fixes all Spidermonkey builds on ARM. It's a bit controversial in that it uses GCC 4.9 for Spidermonkey 1.7 which stops MethodJIT from breaking. This bug was found in master a few days ago and the tests were disabled, which I suspect means we just have a broken Spidermonkey MethodJIT on ARM. Short of disabling it, this is the only way I could fix it.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16850
base-commit: f57fe6c2f92f4390ebad951fc39d7324a47487a7
