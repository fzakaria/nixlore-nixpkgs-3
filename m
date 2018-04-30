From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox.service failing with 'ConditionVirtualization=oracle not met'
Date: Mon, 30 Apr 2018 10:18:01 +0000
Message-ID: <39710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39710
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to use NixOps to deploy locally to VirtualBox, and it's failing because `virtualbox.service` is inactive. After looking more closely, this is because of an issue with the VirtualBox Guest Services.


### Steps to reproduce

in `configuration.nix`:

```nix
virtualisation.virtualbox.guest.enable = true;
```
After `nixos-rebuild switch`:

```bash
$ sudo systemctl status virtualbox
● virtualbox.service - VirtualBox Guest Services
   Loaded: loaded (/nix/store/4qf8jzigly950s005qc5n0w282m50dz6-unit-virtualbox.service/virtualbox.service; enabled; vendor preset: enabled)
   Active: inactive (dead)

Apr 27 08:31:45 nixos systemd[1]: Dependency failed for VirtualBox Guest Services.
Apr 27 08:31:45 nixos systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
Apr 27 09:33:28 nixos systemd[1]: Dependency failed for VirtualBox Guest Services.
Apr 27 09:33:28 nixos systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
Apr 27 22:58:10 nixos systemd[1]: Dependency failed for VirtualBox Guest Services.
Apr 27 22:58:10 nixos systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
Apr 29 02:03:16 nixos systemd[1]: Dependency failed for VirtualBox Guest Services.
Apr 29 02:03:16 nixos systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
Apr 30 18:00:15 nixos systemd[1]: Dependency failed for VirtualBox Guest Services.
Apr 30 18:00:15 nixos systemd[1]: virtualbox.service: Job virtualbox.service/start failed with result 'dependency'.
```

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132155.b50443b5c4a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(vaibhavsagar): `"nixpkgs-unstable-18.09pre135090.c86c9b202e4"`
 - channels(root): `"nixos-18.03.132155.b50443b5c4a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39710
