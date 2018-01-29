From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Mon, 29 Jan 2018 14:39:24 +0000
Message-ID: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I thought I fixed the sage build (https://github.com/NixOS/nixpkgs/pull/34291).
It built sandboxed on my and @7c6f434c's machines. But then the [Hydra build failed](https://hydra.nixos.org/job/nixpkgs/trunk/sage.x86_64-linux) because the latex package xcolor is missing. The package was available on my machine, but should not have been available in the sandbox.

### Steps to reproduce

Build sage from https://github.com/timokau/nixpkgs/tree/sage-fix-shebangs-unstable.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12pre5873_b76e282d`
 - channels(root): `"nixos-17.09.2875.c2b668ee726, pkgs-unstable-18.03pre126020.931a0b8be80, unstable-18.03pre126508.8ecadc12502"`
 - channels(timo): `"unstable-18.03pre117327.3fe7cddc30"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34387
