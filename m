From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gfortran/gcc: simplify & clean up on Darwin
Date: Tue, 21 Mar 2017 05:38:31 +0000
Message-ID: <24152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24152
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should eliminate the branched logic for gfortran on Darwin, as well as preventing accidental inclusion of impure paths in gcc and gfortran builds.

Note that I don't think this will be a mass Linux rebuild, because I null out the `prePatch` on anything but a Darwin stdenv. It also won't mass-rebuild Darwin, so it should be pretty safe.

cc @adnelson 

P.S: I tested the new `gfortran` expression with `numpy` on Darwin and it seemed to be building fine...

###### Motivation for this change

The forked gfortran expression had broken on the latest LLVM 4 branch of the Darwin stdenv, so I noticed the fork and decided to kill it.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24152
base-commit: 7ad3fd7ca72113d2790aa223afdb9faa70e9fb7d
