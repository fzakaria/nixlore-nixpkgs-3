From: "heilkn" <heilkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] LiE: include forgotten file INFO.a by installation
Date: Thu, 14 Jul 2016 12:30:49 +0000
Message-ID: <16951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16951
X-GitHub-Login: heilkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Hello!

Sorry for bringing this up again. During installation phase the file INFO.a was forgotten to be copied to $out. At the moment many builtin functions are not available rigth now. For example start lie
% lie
and then run

> max_sub(B3)
> this should not return an error but a list of sub algebras.

@jagajaga 
Please consider to merge heilkn:lie again.

I'm sorry for the inconvenience.

Kind regards

Konstantin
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16951
base-commit: 13160d9c10a0e1f77bf03e59fd9ee29b946cf9a5
