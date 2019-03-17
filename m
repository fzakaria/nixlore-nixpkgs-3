From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nixpkgs-manual] wrapProgram needs clarification about required build input
Date: Sun, 17 Mar 2019 13:15:43 +0000
Message-ID: <57792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57792
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The section [3.6. Shell functions](https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions) of the nixpkgs manual says

> The standard environment provides a number of useful functions.

This reads like all functions were included into stdenv by default and could just be used.
But when trying to use the `wrapProgram` function in a postInstall script, I get the following error: `/nix/store/k6abmi6ksv6w12mg0kw14i18qpxzsdap-stdenv-linux/setup: line 99: wrapProgram: command not found`

When looking at other derivations in nixpkgs, it turns out that they have added `makeWrapper` to their nativeBuildInputs.

I want to get confirmation that I didn't miss anything here and would then volunteer to fix the docs.
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.27, NixOS, 18.09.2327.37694c8cc0e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2327.37694c8cc0e, nixos-unstable-19.09pre172038.5d3fd3674a6"`
 - channels(user): `"home-manager-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57792
