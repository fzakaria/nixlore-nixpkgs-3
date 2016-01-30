From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Sat, 30 Jan 2016 06:24:34 +0000
Message-ID: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation of #12516
# Description

Make lightdm the default display manager (instead of slim).
# Details

slim is an suboptimal choice as default display manager for a few reasons:
- make nix configuration more complex(#4300)
- is not documented (documentation site is dead)
- is abandonned since 2013
- is not fully compatible with systemd ([source](https://wiki.archlinux.org/index.php/SLiM))
- make the NixOS manual configuration examples not working out of the box (see #12516 for details)

Slim is a very good and light display manager and should be available.
But as it is more likely an advanced user choice and it involves some extra setting to play well with the rest, its usage should be explicit by setting `services.xserver.displayManager.slim.enable` to `true`.

As no mention of the default display manager was made in the documentation, no change or addition was made.
I can add documentation if necessary.

---

As it is changing a default behavior, it would be nice to have some message on upgrade or an announcement on the ML upon merging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12690
base-commit: d28a06553eaf2d065c6f867d6a90d8ba51c90121
