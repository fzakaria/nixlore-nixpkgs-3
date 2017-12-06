From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.withPackages example doesn't work in shell.nix
Date: Wed, 06 Dec 2017 05:08:33 +0000
Message-ID: <32372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32372
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I follow [example "9.11.1.1.3. Temporary Python environment with nix-shell"](https://nixos.org/nixpkgs/manual/#using-python) and it works.
I follow example "9.11.1.1.3.1. Load environment from .nix expression", and it doesn't.

### Steps to reproduce

Run `nix-shell -p 'python35.withPackages (ps: [ps.numpy ps.toolz])'`, get dropped into a shell with python and numpy.

Save
```{.nix}
with import <nixpkgs> {};

python35.withPackages (ps: [ps.numpy ps.toolz])
```
to `shell.nix` and run nix-shell. Get dropped into a shell without python. It still downloads packages beforehand though.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(monk): `""`
 - channels(root): `"nixos-17.09.2281.b4a0c011e81"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
and same on unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32372
