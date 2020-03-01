From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -E doesn't work as expected
Date: Sun, 01 Mar 2020 08:16:26 +0000
Message-ID: <81422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81422
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Doing `overrideAttrs` on a derivation with `nix-shell -E` doesn't have any effect.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-shell -E '(import <nixpkgs> {}).zsnes'`.
This will setup zsnes as expected.
2. Exit that shell.
3. Run `nix-shell -E  '(import <nixpkgs> {}).zsnes.overrideAttrs (o: { src = ~/Downloads/wayland-1.18.tar.xz;})'`
This will create a shell with the original zsnes. The new source archive could be anything. Building this expression in nix repl works as expected.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(saga): `"nixos-19.09-19.09.2070.b9cb3b2fb2f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81422
