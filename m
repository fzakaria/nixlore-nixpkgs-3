From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs/ghcjsHEAD: Use separate patch files to fix build of ghcjs
Date: Sun, 08 Oct 2017 09:31:26 +0000
Message-ID: <30214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30214
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In #29696 I removed the patch for building `ghcjs` using cabal-install 2.0 since it had been merged upstream into `GHCJS 8.0` (`ghcjsHEAD` in `nixpkgs`). However, I’ve missed that this is also used for `ghcjs` which still needs this patch and is currently broken due to this change (sorry about this).

###### Things done

Separate the patch files for `ghcjsHEAD` and `ghcjs` and include the `cabal-install 2.0` patch for `ghcjs`.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30214
base-commit: 9b4f74e38fa6fbccc8e3d7843d8035c1fd2a072c
