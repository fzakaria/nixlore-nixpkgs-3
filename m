From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage-1: add mechanism which lustrates all impurities from /
Date: Tue, 16 Aug 2016 22:37:09 +0000
Message-ID: <17784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17784
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This mechanism can be used for either:
- Return an existing NixOS install to its "first boot" state; or
- Turn a non-NixOS install into a NixOS system (see below)

> lustrate /ˈlʌstreɪt/ verb:
> "purify by expiatory sacrifice, ceremonial washing, or some other ritual action."
- `sudo touch /etc/NIXOS_LUSTRATE`
  ⇒ on next reboot, during stage 1, everything but `/nix` and `/boot`
  is moved to `/old-root`
- `echo "etc/passwd" | sudo tee -a /etc/NIXOS_LUSTRATE`
  ⇒ on next reboot, during stage 1, everything but `/nix` and `/boot`
  is moved to `/old-root`; _except_ `/etc/passwd` which is copied back.

Useful for installing NixOS in place on another distro. For instance:
```
$ nix-env -iE '_: with import <nixpkgs/nixos> { configuration = {}; }; with config.system.build; [ nixos-generate-config manual.manpages ]'
$ sudo mkdir /etc/nixos
$ sudo `which nixos-generate-config`
```
… edit the configuration files in `/etc/nixos` using `man configuration.nix`  if needed

  maybe add: `users.extraUsers.root.initialHashedPassword = ""` ?

… Build the entire NixOS system and link it to the system profile:
```
$ nix-env -p /nix/var/nix/profiles/system -f '<nixpkgs/nixos>' -iA system
```
… If you were using a single user install:
```
$ sudo chown -R 0.0 /nix
```
… NixOS is about to take over
```
$ sudo touch /etc/NIXOS
$ sudo touch /etc/NIXOS_LUSTRATE
```
… Let's keep the configuration files we just created
```
$ echo etc/nixos | sudo tee -a /etc/NIXOS_LUSTRATE
```
```
$ sudo mv -v /boot /boot.bak &&
  sudo /nix/var/nix/profiles/system/bin/switch-to-configuration boot
$ sudo reboot
```
… NixOS boots, Stage 1 moves all the old distro stuff in `/old-root`.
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @edolstra @domenkozar @aszlig @cleverca22 @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17784
base-commit: 65ef681c94c6ce201db1134616733f2e60aa91ba
