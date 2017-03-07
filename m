From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: ghcjs shims: dc034a0 -> b970152
Date: Tue, 07 Mar 2017 19:56:17 +0000
Message-ID: <23611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23611
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.compiler.ghcjs` is currently broken due to `tasty-ant-xml`, where we are waiting for a newer version to be picked up by hackage2nix.
But `haskell.compiler.ghcjsHEAD` builds and of course I tested `ghcjs` with a fewer other local fixes.

###### Motivation for this change
There are some important fixes in there. I was bitten in particular by wrongly translated file permissions in the `base` shim, which is fixed now.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23611
base-commit: feab711f84f32ff92978b971585026ed247e3a98
