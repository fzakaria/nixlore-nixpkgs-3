From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: souffle-1.2.0 doesn't compile on darwin; lsb-release is not supported
Date: Wed, 02 May 2018 13:08:34 +0000
Message-ID: <39854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39854
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We recently updated souffle from 1.0.0 to 1.2.0. Testing it on macOS, I run into the problem described below.
Source is that 1.2 has added a dependency to `lsb-release` which does not seem to be supported on darwin.
The derivation needs to be adapted, such that it builds successfully on darwin, too.

### Steps to reproduce
```
$ nix-env -iA nixpkgs.souffle
installing 'souffle-1.2.0'
error: Package ‘
4’ in /nix/store/z320n9nj48lsdnf91b18gf3m1bxwmms6-nixpkgs/nixpkgs/pkgs/os-specific/linux/lsb-release/default.nix:29 is not supported on ‘x86_64-apple-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39854
