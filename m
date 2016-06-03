From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dwarf Fortress expression should set `dontPatchELF = true`
Date: Fri, 03 Jun 2016 22:37:52 +0000
Message-ID: <15969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15969
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you look at https://github.com/NixOS/nixpkgs/blob/224c24f0302f38c0d0c816c3b20d3f54c907d70d/pkgs/games/dwarf-fortress/game.nix#L31-L34 — it’s using `patchelf`, and not setting`dontPatchELF = true`.

Most probably it should do that, as suggested by @ttuegel on freenode/#nixos:
- 22:10 <ttuegel> michalrus: Oh! You probably need to set `dontPatchELF = true;' in your derivation. If that doesn't work, report it over at https://github.com/nixos/patchelf.
- 22:13 <michalrus> Dwarf Fortress uses patchelf manually and they don’t use dontPatchELF, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/dwarf-fortress/game.nix
- 22:16 <ttuegel> michalrus: They really should... I guess they just get lucky that the automated patchelf call doesn't break anything.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15969
