From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merge nixpkgs-channels repo into nixpkgs
Date: Tue, 15 Oct 2019 11:16:07 +0000
Message-ID: <71176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71176
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once upon a time, the `nixpkgs-channels` repo was created to prevent people from (accidentally) pushing to `nixos-*` branches. However, nowadays this can also be accomplished using branch protection. So we don't need a separate channels repo anymore. Having one repo has several advantages:

* Simpler: no need to have two remotes in Git.
* Less disk space: `fetchGit` stores clones of different repos separately, so if you do a `fetchGit` of both `nixpkgs` and `nixpkgs-channels`, you end up using twice the disk space.
* Makes flakes easier to use: flake references allow you to override a branch (e.g. `nix build nixpkgs/nixos-19.09#hello`), but this doesn't work if the branch is in another repo (you'd have to say `nix build github:NixOS/nixpkgs-channels/nixos-19.09#hello`).

Proposal:

* We add branch protection for the `nixos-*` and `nixpkgs-*` branches.
* The channel updater script (https://github.com/NixOS/nixos-channel-scripts/blob/3e89acae6a263a0c0af0526c161a42c296bb4835/mirror-nixos-branch.pl#L226-L228) will start pushing to both `nixpkgs` and `nixpkgs-channels` (the latter for compatibility).
* We remove references to `nixpkgs-channels` from the docs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71176
