From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dhall-to-nix is broken
Date: Fri, 13 Jul 2018 18:52:36 +0000
Message-ID: <43491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43491
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`dhall-to-nix` is broken on `nixpkgs-unstable` and `master` because it depends on `hnix`, which is marked as broken.

### Steps to reproduce

```
% nix build -f channel:nixpkgs-unstable dhall-nix
error: Package ‘hnix-0.5.1’ in /nix/store/xxlcx74wm8b4bphi9qpcb213zvm3d7b5-nixexprs.tar.xz/pkgs/development/haskell-modules/hackage-packages.nix:103441 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.53, NixOS, 18.03.132865.411cc559c05 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(manveru): `""`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43491
