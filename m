From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option broken and 18.09 beta
Date: Wed, 03 Oct 2018 08:50:51 +0000
Message-ID: <47722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47722
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
cc @samueldr @vcunat is this a release blocker?
```
$ nixos-option networking.useDHCP

This attribute set contains:
error:
syntax
error,
unexpected
:,
expecting
```


### Steps to reproduce

Run `nixos-option` on current 18.09 beta (7f70ebf30b8). Unstable seems to be affected too.

## Technical details

Seems to be a fairly simple case of nixos-option capturing *all* the output of nix-instantiate, including the missing-NIX_PATH-entry warning. I'll have a look at fixing this.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.71, NixOS, 18.09beta696.7f70ebf30b8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09beta696.7f70ebf30b8, nixos-unstable-19.03pre154105.e1605d9b21b"`
 - channels(steam): `""`
 - channels(linus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47722
