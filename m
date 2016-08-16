From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-install: cleanups & improvements to run on non-NixOS systems
Date: Tue, 16 Aug 2016 01:53:18 +0000
Message-ID: <17768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17768
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Fix `--no-bootloader` which didn't do what it advertised
- Hardcode `nixbld` GID so that systems which do not have a `nixbld` group
  can still run `nixos-install` (only with `--closure` since they can't
  build anything)
- Cleanup: get rid of `NIX_CONF_DIR`(`=/tmp`)`/nix.conf` and pass arguments instead
- Cleanup: don't assume that the target system has `'<nixpkgs/nixos>'` or
  `'<nixos-config>'` to see if `config.users.mutableUsers`. Instead check if
  `/var/setuid-wrappers/passwd` is there

Installing NixOS now works from a Ubuntu host (using --closure).
###### Things done

`nix-build -A tests.installer.simple '<nixpkgs/nixos/release.nix>'` succeeds ✓
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @edolstra @domenkozar

Will merge in a couple of days if I don't hear any objections.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17768
base-commit: 1759825b34cad43f8925aa015c80f56a57eb12e6
