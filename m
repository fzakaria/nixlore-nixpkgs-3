From: "ChengCat" <ChengCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: check-meta.nix doesn't work with insecure packages
Date: Tue, 19 Nov 2019 04:06:34 +0000
Message-ID: <73737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73737
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`check-meta.nix` would raise an unrelated error when trying to use an insecure package:
```
error: attribute 'name' missing, at /nix/store/***/nixos/pkgs/stdenv/generic/check-meta.nix:70:52
```

**To Reproduce**
Steps to reproduce the behavior:
1. put any package marked with `knownVulnerabilities` in system.packages (e.g. evilvte); 
2. run `nixos-rebuild switch`

**Expected behavior**
An error stating the package is insecure, or allows the package to be used if it is in `nixpkgs.config.permittedInsecurePackages`.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173147.77295b0bd26 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09.1282.e6d584f6dd2"`
 - channels(cheng): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73737
