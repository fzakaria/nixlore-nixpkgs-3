From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix perl package CatalystXScriptServerStarman (and indirectly, hydra)
Date: Thu, 11 Aug 2016 20:17:00 +0000
Message-ID: <17673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17673
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `hydra` service is not working due to an issue in `CatalystXScriptServerStarman`, which is one of its dependencies. See #16074 and #17624
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes #16074 and #17624

Reported upstream: https://rt.cpan.org/Public/Bug/Display.html?id=116910

If people are happy about this change, can we merge it soon? Otherwise the `hydra` service exported from `<nixpkgst/nixos/modules/services/continuous-integration/hydra/default.nix>` doesn't work as expected (see #16074 and #17624).

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17673
base-commit: a97df891fee47f9eda8145f2485c0d7673916fde
