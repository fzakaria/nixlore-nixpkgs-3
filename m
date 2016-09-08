From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: encrypt swap partitions by default
Date: Thu, 08 Sep 2016 15:26:30 +0000
Message-ID: <18443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18443
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Modify `nixos-generate-config` so that swap partitions are encrypted by defaults, and use a UUID/label insensitive addressing.

Swap Encryption is really the sensible default given the amount of sensitive information that RAM can contain. See also #8277.

cc @edolstra
###### Things done

Tested with:
```
nix-build '<nixpkgs/nixos>' -A config.system.build.nixos-generate-config &&
  ./result/bin/nixos-generate-config --dir .
```
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18443
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
