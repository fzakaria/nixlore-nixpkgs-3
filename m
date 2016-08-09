From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Expose nixos-tools (nixos-{generate-config, install, option, rebuild}) into nixpkgs
Date: Tue, 09 Aug 2016 16:27:45 +0000
Message-ID: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The goal is to make it easier to work on these tools. It's generally easier to work on a script that's in a nixpkgs derivation rather than one that's in a nixos module.

Also, since most users coming to NixOS are likely to have an existing Linux install, this should also enable us to deliver a simple way to install NixOS from their existing Linux distro, without having to write a USB stick or burn a DVD. The workflow would be something like
- `sudo mkdir /nix ; chown …`
- `curl nixos.org… | sh`
- `fdisk; fsck; mount /mnt…`
- `nix-env -iA nixos-generate-config nixos-install`
- `nixos-generate-config; nixos-install…`

(Note: I haven't tested this workflow yet but this PR is a step in that direction)
###### Things done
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

cc @edolstra @shlevy @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17616
base-commit: 582313bafef4c81cb6df2dcf2ece4757eb5c8082
