From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg.xf86-video-intel: 2018-12-03 -> 2019-12-09
Date: Wed, 18 Dec 2019 03:12:13 +0000
Message-ID: <75852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75852
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
IRC user couldn't compile it on 32bit. Turns out the gcc 8 update broke the 32 bit build, which was already fixed in master, see https://gitlab.freedesktop.org/xorg/driver/xf86-video-intel/commit/9e6e003e3468dca674ac848e2669af973da02fd4

I updated it to latest master and also switched the repository to the new gitlab-hosted one. The old source https://cgit.freedesktop.org/xorg/driver/xf86-video-intel/ points to it at the top

Ping @dtzWill (last update in https://github.com/NixOS/nixpkgs/pull/51705), @abbradar @fpletz @steveeJ (testers from https://github.com/NixOS/nixpkgs/issues/21953)

###### Things done

- [x] Build the package successfully with `nix-build -A pkgsi686Linux.xorg.xf86videointel -A xorg.xf86videointel`
- [x] Tested it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75852
base-commit: 9faa37cfdf30bd740c6275f507b8719bb48d3433
