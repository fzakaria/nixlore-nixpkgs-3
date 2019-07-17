From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cachix breaks `nix-env -qaP` (missing override attribute)
Date: Wed, 17 Jul 2019 22:38:44 +0000
Message-ID: <65007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65007
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cachix on master breaks `nix-env -qaP` and similar tools such as `nix-index` as a result of adding `override` to the package.
I pinned a previous version on my system to get things to behave properly again but this should get patched.

### Steps to reproduce

```sh
> nix-env -qaP
error: attribute 'override' missing, at /nix/store/1wm96xspd9vqf6avb40mfhdgl8zhfrm0-nixos-19.09pre185176.1036dc66416/nixos/pkgs/development/tools/cachix/default.nix:3:2
```

## Technical details

```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.09pre185176.1036dc66416 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(camus): `"home-manager, nextbookit, nixos-mio"`
 - channels(root): `"nixos-19.09pre185176.1036dc66416, nixos-hardware, nixos-stable-18.09.2574.a7e559a5504"`
 - channels(guest): `"nixos-unstable-19.09pre183392.83ba5afcc96, nixpkgs-19.03.172979.8634c3b6199, nixpkgs-unstable-19.09pre183693.baa75f0c25a, nixos-19.03-19.03.172979.8634c3b6199"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65007
