From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-packages: get rid of extra build depedencies for manpages
Date: Mon, 17 Jul 2017 16:53:47 +0000
Message-ID: <26818.c315813075@nixpkgs.nixlore.dev>
In-Reply-To: <26818@nixpkgs.nixlore.dev>
References: <26818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26818#issuecomment-315813075
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From earlier in the journal:
```
Jul 14 06:15:40 webserver update-nixos-unstable-start[31959]: release is ‘nixos-17.09pre110815.1e1472ed93’ (build 56296734), eval is 1375288, prefix is nixos/unstable/nixos-17.09pre110815.1e1472ed93, Git commit is 1e1472ed93e1256dfdac4908ae8edcb90ceff21c
Jul 14 06:15:41 webserver update-nixos-unstable-start[31959]: Fetching origin
Jul 14 06:15:43 webserver update-nixos-unstable-start[31959]: Auto packing the repository in background for optimum performance.
Jul 14 06:15:43 webserver update-nixos-unstable-start[31959]: See "git help gc" for manual housekeeping.
Jul 14 06:15:43 webserver update-nixos-unstable-start[31959]: Auto packing the repository in background for optimum performance.
Jul 14 06:15:43 webserver update-nixos-unstable-start[31959]: See "git help gc" for manual housekeeping.
Jul 14 06:15:55 webserver update-nixos-unstable-start[31959]: To https://github.com/NixOS/nixpkgs-channels.git
Jul 14 06:15:55 webserver update-nixos-unstable-start[31959]:    02a268430e..1e1472ed93  1e1472ed93e1256dfdac4908ae8edcb90ceff21c -> nixos-unstable
Jul 14 06:16:02 webserver update-nixos-unstable-start[31959]: downloading /nix/store/vg4kiyb686gj8210ch0vwhz53a0h7nda-nixos-channel-17.09pre110815.1e1472ed93/tarballs/nixos-17.09pre110815.1e1472ed93.tar.xz to /data/releases/tmp/release-nixos-unstable/nixos-17.09pre110815.1e1472ed93/nixexprs.tar.xz...
Jul 14 06:16:07 webserver update-nixos-unstable-start[31959]: downloading /nix/store/gg6r3q688c9xf99dmdwhv6x80p6dylsw-nixos-minimal-17.09pre110815.1e1472ed93-x86_64-linux.iso/iso/nixos-minimal-17.09pre110815.1e1472ed93-x86_64-linux.iso to /data/releases/tmp/release-nixos-unstable/nixos-17.09pre110815.1e1472ed93/nixos-minimal-17.09pre110815.1e1472ed93-x86_64-linux.iso...
Jul 14 06:16:38 webserver update-nixos-unstable-start[31959]: downloading /nix/store/0caqaz6rg86908c6gxjc4cifmg2cc8q1-nixos-minimal-17.09pre110815.1e1472ed93-i686-linux.iso/iso/nixos-minimal-17.09pre110815.1e1472ed93-i686-linux.iso to /data/releases/tmp/release-nixos-unstable/nixos-17.09pre110815.1e1472ed93/nixos-minimal-17.09pre110815.1e1472ed93-i686-linux.iso...
Jul 14 06:17:13 webserver update-nixos-unstable-start[31959]: warning: unable to download ‘https://cache.nixos.org/nar/120ylni7fwsknrgabxsp7z9fsmxrcdjic05jm634qdankswck53z.nar.xz’: HTTP error 200 (curl error: Stream error in the HTTP/2 framing layer); retrying in 336 ms
Jul 14 06:17:38 webserver update-nixos-unstable-start[31959]: downloading /nix/store/c0vr5dc0564q7hx38lzsb44p0lqbixfy-nixos-graphical-17.09pre110815.1e1472ed93-x86_64-linux.iso/iso/nixos-graphical-17.09pre110815.1e1472ed93-x86_64-linux.iso to /data/releases/tmp/release-nixos-unstable/nixos-17.09pre110815.1e1472ed93/nixos-graphical-17.09pre110815.1e1472ed93-x86_64-linux.iso...
Jul 14 06:19:24 webserver update-nixos-unstable-start[31959]: downloading /nix/store/vdpk3b74pasjcxlk3qb3z0si985a9yl0-nixos-ova-17.09pre110815.1e1472ed93-x86_64-linux/nixos-17.09pre110815.1e1472ed93-x86_64-linux.ova to /data/releases/tmp/release-nixos-unstable/nixos-17.09pre110815.1e1472ed93/nixos-17.09pre110815.1e1472ed93-x86_64-linux.ova...
Jul 14 06:23:16 webserver update-nixos-unstable-start[31959]: error: path ‘/nix/store/042yklr7p47rqcq56yr5s6qh0xslhlbp-llvm-4.0.1-man’ is not valid
Jul 14 06:23:16 webserver update-nixos-unstable-start[31959]: Died at /nix/store/3hdvsww1aqbq0d6dyqa1agfx2q5xc42c-nixos-channel-scripts/bin/.mirror-nixos-branch-wrapped line 159.
```
So it updated the `nixpkgs-channels` to eval 1375288, but the rest of the release failed.  Then the restart made 1375288 no longer the latest release on Hydra so it went back in time.
