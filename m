From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-packages: get rid of extra build depedencies for manpages
Date: Mon, 17 Jul 2017 13:22:26 +0000
Message-ID: <26818.c315753851@nixpkgs.nixlore.dev>
In-Reply-To: <26818@nixpkgs.nixlore.dev>
References: <26818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26818#issuecomment-315753851
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both nixos.org and Hydra has a disk full. Both seem fine now. However, the `nixos-unstable` channel cannot update:
```
Jul 17 13:15:12 webserver update-nixos-unstable-start[28946]: release is ‘nixos-17.09pre110737.02a268430e’ (build 56231260), eval is 1375007, prefix is nixos/unstable/nixos-17.09pre110737.02a268430e, Git commit is 02a268430e13061aad441ec4a28579d46af79e33
Jul 17 13:15:12 webserver update-nixos-unstable-start[28946]: Fetching origin
Jul 17 13:17:28 webserver update-nixos-unstable-start[28946]: From https://github.com/NixOS/nixpkgs
Jul 17 13:17:28 webserver update-nixos-unstable-start[28946]:  * [new branch]            nginx-gzip-vary -> origin/nginx-gzip-vary
Jul 17 13:17:28 webserver update-nixos-unstable-start[28946]: Auto packing the repository in background for optimum performance.
Jul 17 13:17:28 webserver update-nixos-unstable-start[28946]: See "git help gc" for manual housekeeping.
Jul 17 13:17:28 webserver update-nixos-unstable-start[28946]: Auto packing the repository in background for optimum performance.
Jul 17 13:17:28 webserver update-nixos-unstable-start[28946]: See "git help gc" for manual housekeeping.
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]: To https://github.com/NixOS/nixpkgs-channels.git
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]:  ! [rejected]              02a268430e13061aad441ec4a28579d46af79e33 -> nixos-unstable (non-fast-forward)
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]: error: failed to push some refs to 'https://github.com/NixOS/nixpkgs-channels.git'
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]: hint: Updates were rejected because a pushed branch tip is behind its remote
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]: hint: counterpart. Check out this branch and integrate the remote changes
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]: hint: (e.g. 'git pull ...') before pushing again.
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]: hint: See the 'Note about fast-forwards' in 'git push --help' for details.
Jul 17 13:17:33 webserver update-nixos-unstable-start[28946]: Died at /nix/store/rliwwbr2nnszan9nxp76lmx7js3kriq8-nixos-channel-scripts/bin/.mirror-nixos-branch-wrapped line 88.
```
Looks like the channel would go back in time. Maybe some builds got restarted?
