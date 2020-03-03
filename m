From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Gnome 3.36
Date: Tue, 03 Mar 2020 15:29:35 +0000
Message-ID: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been running this for a while. The gjs-92 release fixed most crashes in gnome-shell. So things are reasonably stable at this point.

I've gone through the release notes, and hopefully caught most dropped dependencies and such, but might have missed some.

See https://github.com/NixOS/nixpkgs/projects/24 for progress.

#### Things done

- webkitgtk: pruned libglvd-headers patch according to [what gentoo does](https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=6030950f383729aef2ede1f2a0dc90514b260981). There's still some bugs with epiphany though which causes some sites to crash the webprocess. 

#### Required updates which can be merged outside gnome-3.36
- wayland-protocols-1.20 (needed by mutter), see https://github.com/NixOS/nixpkgs/pull/81407
- gom (https://github.com/NixOS/nixpkgs/pull/81616)
- malcontent (https://github.com/NixOS/nixpkgs/pull/81431)
- gmime3 bump and vala support

#### Hydra
https://hydra.nixos.org/jobset/nixpkgs/gnome#tabs-evaluations

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81626
base-commit: 986fbf47998f6ad70a084e702db24c11a01e5a83
