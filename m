From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Agda: 2.4.2.3 -> 2.5.1
Date: Sat, 21 May 2016 16:42:10 +0000
Message-ID: <15595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15595
X-GitHub-Login: laMudri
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
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This PR contains a few things associated with updating from `Agda-2.4.2.3` to `Agda-2.5.1`. It fixes #15306 by compiling all of the built-in modules in the `postInstall` section. Then, `agda-stdlib` and `agda-prelude` have been updated to versions which work with the new version.

I've tested `agda-mode` and tested checking modules using `agda-stdlib`. I don't know what `agda-ghc-names` is about, but I vaguely assume that it works. `agda-ghc-names --help` works, anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15595
base-commit: 3a1beb6347799a8d8f3290a6158b2d5249c7ecb8
