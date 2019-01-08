From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghcjs710 imports non-existent .nix file
Date: Tue, 08 Jan 2019 05:14:38 +0000
Message-ID: <53625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53625
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to build `haskell.packages.ghcjs710` in current nixpkgs master gives the following error:

```
error: getting status of '/path/to/nixpkgs/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix': No such file or directory
```

Presumably this is a leftover from when ghc 7.10 was removed, as `ghcjs` points to `ghcjs84`.

### Steps to reproduce

```nix-build -A haskell.packages.ghcjs710```
Tested on e39ff06b16324025ecfe50e70b890e2286ff4338.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1853.c2950341d03, nixos-unstable-19.03pre162468.ad3e9191d16"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53625
