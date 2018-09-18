From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error when cross-building append-initrd-secrets
Date: Tue, 18 Sep 2018 17:47:26 +0000
Message-ID: <46847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46847
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm currently trying to deploy a aarch64 system from a x86_64 system, but it fails with:

> error: a 'x86_64-linux' is required to build '/nix/store/j16l9pjhcbjfjwrbcylwb36b2clll67k-append-initrd-secrets.drv', but I am a 'aarch64-linux'

### Steps to reproduce

```
$ nixos-rebuild -I nixos-config=./configuration.nix --build-host root@192.168.178.45 --target-host root@192.168.178.45 switch
```

## Technical details

#### Deploying system

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.70, NixOS, 18.03.133231.01f5e794913 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(janne): `""`
 - channels(root): `"nixos-18.03.133231.01f5e794913, nixos-unstable-18.09pre140958.696c6bed4e8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

#### System being deployed

```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.18.7, NixOS, 19.03.git.56b9f6fc8e1 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-19.03.git.56b9f6fc8e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46847
