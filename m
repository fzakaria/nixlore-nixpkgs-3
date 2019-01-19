From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't remove channel with nix-channel
Date: Sat, 19 Jan 2019 12:22:33 +0000
Message-ID: <54313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54313
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-shell -p nix-info --run "nix-info -m"` show me a channel that i want to remove

but `nix-channel --list` doesn't show it

and `nix-channel --remove unstable` doesn't remove it


### Steps to reproduce

I don't remember the exact command that i ran, but i guess, it was something like this one

```sh
nix-channel --add https://nixos.org/channels/nixos-unstable unstable
```


Trying to remove it

```
nix-channel --remove unstable
error: opening '/home/pinage404/.nix-channels' for writing: Read-only file system

sudo nix-channel --remove unstable
[sudo] Mot de passe de pinage404 :
```

But the channel is still here

```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(pinage404): `"nixos-18.09.1922.97e0d53d669, nixos-unstable-19.03pre166449.be445a9074f, unstable"`
 - channels(root): `"nixos-18.09.1853.c2950341d03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

But not everywhere

```sh
nix-channel --list
nixos https://nixos.org/channels/nixos-18.09
nixos-unstable https://nixos.org/channels/nixos-unstable
```


## Technical details

```sh
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(pinage404): `"nixos-18.09.1922.97e0d53d669, nixos-unstable-19.03pre166449.be445a9074f, unstable"`
 - channels(root): `"nixos-18.09.1853.c2950341d03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54313
