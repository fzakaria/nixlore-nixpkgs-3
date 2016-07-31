From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] leo2: remove use of `builderDefsPackage`
Date: Sun, 31 Jul 2016 11:32:02 +0000
Message-ID: <17398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17398
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To replace `builderDefsPackage`. Note, the new build does not copy the entire build directory to `$out`, only the resulting binary. I _think_ this is OK and I have verified that the binary does work with an example input file (`SET014^4.p` from the TPTP library). I don't use leo myself however so I cannot validate further.

There is a newer version of leo available (1.7.0) but I thought it out of scope for this PR.

See #4210 for further motivation.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17398
base-commit: 5088f24dedd7a8905807ff7f5462020f2e5d8d78
