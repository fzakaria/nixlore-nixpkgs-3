From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: Factoring out unfree non-redistributable vs. unfree redistributale licenses
Date: Sun, 23 Sep 2018 18:10:14 +0000
Message-ID: <47237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47237
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we have a catch-all `unfreeRedistributable` license that is intended
to allow Hydra to build these packages; however, there are two issues:

1. It's not currently working (check any unfreeRedistributable package and you
will not see it on Hydra's jobset). For example, a search for aliza [1] on hydra [2]
comes up empty.

2. It obscures the actual license in question for a package.

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/medicine/aliza/default.nix
[2] https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47237
base-commit: cb0a2589108f4712dcf47091adb91588cdab0368
