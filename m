From: "Ekdohibs" <Ekdohibs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspicious-looking gc profiles root in NixOS 18.03
Date: Sat, 25 Aug 2018 14:16:09 +0000
Message-ID: <45626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45626
X-GitHub-Login: Ekdohibs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I installed NixOS 18.03 from a live USB stick on Jun 12, following the manual. When I look at `/nix/var/nix/gcroots/profiles`, it points to `/mnt/nix/var/nix/profiles`, which is very suspicious: presumably, this was the location of the profiles during the live USB installation, as per the manual, but is no longer.
```
$ ls -l /nix/var/nix/gcroots/profiles 
lrwxrwxrwx 1 root root 25 Jun 12 13:55 /nix/var/nix/gcroots/profiles -> /mnt/nix/var/nix/profiles
```
Shouldn't it be `/nix/var/nix/profiles` in the destination instead? If so, there might be a problem in the installation script of NixOS.

### Steps to reproduce

Didn't try to reproduce, as that would mean installing NixOS again. I guess installing NixOS from a live USB, following the instructions from the manual, would trigger that problem.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132750.91b286c8935 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(user): `""`
 - channels(root): `"nixos-18.03.132750.91b286c8935, unstable-18.09pre143771.a8c71037e04"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45626
