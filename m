From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwarf-fortress: dfhack fatal error
Date: Mon, 05 Nov 2018 10:17:10 +0000
Message-ID: <49779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49779
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On both latest stable channel and also confirmed latest unstable, running `dfhack` from the `dwarf-fortress-full` package results in a fatal error:

```
This DF version is missing from hack/symbols.xml, and
you have compiled DFHack with a df-structures (xml)
version that does *not* match the version tracked in git.

If you are not actively working on df-structures and you
expected DFHack to work, you probably forgot to run

    git submodule update

If this does not sound familiar, read Compile.rst and
recompile.
More details can be found in stderr.log in this folder.

DFHack fatal error: Not a known DF version - XML version mismatch (see console or stderr.log)
DFHack will now deactivate.
```

Cleaning `~/.local/share/fdf_linux` doesn't help.

cc @numinit @bendlas et al

### Steps to reproduce

Install `dwarf-fortress-full` (or a variation containing `dfhack`) and run `dfhack`.

## Technical details

```
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1185.9ea650bb5de (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixos-18.09.1185.9ea650bb5de, nixos-unstable-19.03pre156996.c70ad805d21"`
 - channels(patrl): `"nixos-18.09.1023.06fb0253afa, nixos-unstable-19.03pre156996.c70ad805d21"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49779
