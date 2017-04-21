From: "aeph6Ee0" <aeph6Ee0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Declarative_systemd-nspawn_container_service_(Debian)_fails_to_?= =?utf-8?q?build_with_error:_attribute_=E2=80=98instances=E2=80=99_missing?=
Date: Fri, 21 Apr 2017 19:10:07 +0000
Message-ID: <25097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25097
X-GitHub-Login: aeph6Ee0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My goal is to declare a systemd-nspawn service file for a non-NixOS (Debian) container in my `configuration.nix`. Thereby, I would like to declare bindings, network configuration and _auto start_ on boot.

I created a Debian container named "myDebian" in `/var/lib/machines/` (see steps below).

For testing purposes I have this minimal nspawn declaration in my configuration.nix (last line):
```
  environment.systemPackages = with pkgs; [
    debootstrap
  ];

  networking.nat.enable = true;
  networking.nat.internalInterfaces = ["ve-+"];
  networking.nat.externalInterface = "enp0s3";

  systemd.nspawn.myDebian.networkConfig = { Private = false; };
```
When I run `nixos-rebuild switch` in order to apply this configuration, I get:
```bash
$ nixos-rebuild switch
building Nix...
building the system configuration...
error: attribute ‘instances’ missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd-nspawn.nix:112:82
```
I am not sure, if this is the way a non-NixOS systemd-nspawn container should be run (as a service).
Unfortunately, I was not able to find any reference configuration that covered this topic.

### Steps to reproduce
#### Create container image for Debian:
```bash
$ cd /var/lib/machines/
$ mkdir myDebian
$ debootstrap testing myDebian
# umount proc because of issue #20116
$ umount myDebian/proc/
$ systemd-nspawn -D myDebian
$ passwd
$ exit
$ systemd-nspawn -bD myDebian
$ (login as root)
$ apt install dbus
$ poweroff
```
Now the container can be started with `machinectl start  myDebian` or `systemd-nspawn -bD myDebian`.
#### Applying the declarative configuration (see above) fails:
```bash
$ nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-nixos-17.03.1024.2af7c40ed9’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:107:7:
while evaluating the attribute ‘sources’ of the derivation ‘etc’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute ‘source’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:300:9:
while evaluating the option `environment.etc.systemd/nspawn.source':
while evaluating the attribute ‘mergedValue’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:327:19:
while evaluating ‘check’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:168:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:328:10:
while evaluating the attribute ‘buildCommand’ of the derivation ‘nspawn-units’ at /nix/store/43grimr7k0kw7rmywqfdzjbyw6xym9bs-nixos-17.03.1024.2af7c40ed9/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating ‘mapAttrsToList’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:223:23, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:148:28:
while evaluating ‘mapAttrs'’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/attrsets.nix:211:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd-nspawn.nix:112:15:
attribute ‘instances’ missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd-nspawn.nix:112:82
```

## Technical details

* System: `NixOS 17.03.1024.2af7c40ed9 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `17.03.1024.2af7c40ed9`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25097
