From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL: propagate X11 libs even when building statically against them on Darwin
Date: Thu, 08 Mar 2018 11:28:07 +0000
Message-ID: <36514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36514
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages like SDL_image, SDL_mixer, SDL_net, SDL_ttf depend on this.

This reverts a piece of 19130ebc5d05cc7720335c92d68a4fd1faf28dc0.

###### Motivation for this change

https://github.com/NixOS/nixpkgs/commit/19130ebc5d05cc7720335c92d68a4fd1faf28dc0#commitcomment-27987219, search "SDL" in https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs.

###### Things done

- [X] It evaluates.
- [X] Nothing changes on Linux.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Please run ofborg `build SDL SDL_image SDL_mixer SDL_net SDL_ttf` on darwin.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36514
base-commit: 48608f3e16a03f8ddf7597c2ae2c8c012ad198f5
