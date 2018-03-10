From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gfortran fails to build
Date: Sat, 10 Mar 2018 13:10:01 +0000
Message-ID: <36754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36754
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Continuation of #36642.

To summarize: `gfortran` fails to build on my sandboxed nixos machine. Both `gfortran6` and `gfortran7`, 64 and 32 bit fail. The build is using Nix2 and the nixpkgs checkout f8926fbcc9e. Here's the build log:
https://gist.github.com/anonymous/8ddd36ad6fcf2e7dda216391a7a383ae

### Steps to reproduce

Check out f8926b and run `nix-build --check -A gfortran.cc`. Since the build works on hydra and @7c6f434c's machine it might not be reproducible.

Pinging the maintainers @viric @peti.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.09.3129.1dcd022f01b, pkgs-unstable-18.03pre130569.7a04c2ca296, unstable-18.03pre130932.cc4677c36ee"`
 - channels(timo): `"unstable-18.03pre117327.3fe7cddc30"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36754
