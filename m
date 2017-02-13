From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openblas: disable static libs
Date: Mon, 13 Feb 2017 00:49:55 +0000
Message-ID: <22726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22726
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable static on openblas. This should save about 57M from closure sizes.

###### Motivation for this change

openblas adds quite a bit to some bundles in [nix-bundle](https://github.com/matthewbauer/nix-bundle). Hopefully this helps.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Here are the sizes:

```
$ du -shL /nix/store/*-openblas-0.2.19
(old) 92M     /nix/store/...-openblas-0.2.19
(new) 35M     /nix/store/...-openblas-0.2.19
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22726
base-commit: e47ac55a21ce5b7c4b9e7e3a068fb5823a2cb5b0
