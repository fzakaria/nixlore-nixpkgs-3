From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient broken - /usr/bin/perl not found
Date: Sat, 25 May 2019 14:13:52 +0000
Message-ID: <62056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62056
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now if you update the unstable tree and install ddclient the shebang patch is not applied properly and the first line of the script starts with:

`#!/usr/bin/perl`

This reference doesn't exist so the actual binary cannot be started.

### Steps to reproduce

1.) Install ddclient
2.) Attempt to start ddclient

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.13, NixOS, 19.09pre180443.4dd5c93998d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre180443.4dd5c93998d, nixos-small-19.09pre178568.d2cf6fde61d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62056
