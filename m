From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.rank2classes, haskellPackages.grammatical-parsers: missing dependency on markdown-unlit
Date: Wed, 11 Sep 2019 03:38:08 +0000
Message-ID: <68468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68468
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`haskellPackages.rank2classes` and `haskellPackages`.grammatical-parsers` both use `markdown-unlit` in their build process, but don't declare the dependency. This makes them fail.

blamario/grampa#13 fixes both of them, and this issue tracks upstream. If upstream is slow, I"ll look at adding the dependency in `configuration-???.nix`.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to build either package with `allowBroken = true`.

**Expected behavior**
Successful build.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.03.173481.8a30e242181 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173481.8a30e242181, home-manager-19.03, nixos-hardware"`
 - channels(endgame): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ haskellPackages.rank2classes, haskellPackages.grammatical-parsers ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68468
