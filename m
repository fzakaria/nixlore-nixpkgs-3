From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc863.hpc-coveralls fails to configure (deps too restrictive)
Date: Tue, 08 Jan 2019 05:28:04 +0000
Message-ID: <53626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53626
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

hpc-coveralls has bounds that are too tight for aseon and containers, where it would actually compile.
Upstream bug: https://github.com/guillaume-nargeot/hpc-coveralls/issues/82

### Steps to reproduce

```
nix-build . -A haskell.packages.ghc863.hpc-coveralls
```
Tested against e39ff06b16324025ecfe50e70b890e2286ff4338.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1853.c2950341d03 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1853.c2950341d03, nixos-unstable-19.03pre162468.ad3e9191d16"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53626
