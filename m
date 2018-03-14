From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage does not apply patches
Date: Wed, 14 Mar 2018 02:41:23 +0000
Message-ID: <36952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36952
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I developed a overlay for my imag project. imag does not (yet) ship a `Cargo.lock` in its project repository, so I created a `Cargo.lock` and provided it as patch next to the overlay, with the intention to apply this patch to the repository before building it.

Unfortunately does `buildRustPackage` not apply this patch and thus the overlay does not work:

```
ERROR: The Cargo.lock file doesn't exist

Cargo.lock is needed to make sure that cargoSha256 doesn't change
when the registry is updated.
```

Can we please change `buildRustPackage` so that it applies the patches right after fetching the repository?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36952
