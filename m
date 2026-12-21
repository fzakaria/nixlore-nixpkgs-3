From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] futo-restic-proxy, futo-restic: init; nixos/immich: Option to include FUTO Restic backups packages
Date: Mon, 21 Dec 2026 15:22:54 +0000
Message-ID: <604904.rc5003480527@nixpkgs.nixlore.dev>
In-Reply-To: <604904.rc5001573205@nixpkgs.nixlore.dev>
References: <604904@nixpkgs.nixlore.dev> <604904.rc5001573205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604904#discussion_r5003480527
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -463,7 +467,18 @@ in
> [...]
> +            pkgs.futo-restic
> +            pkgs.futo-restic-proxy
> +          ]
> +        else
> +          [
> +            pkgs.restic
> +          ]
> +      );

Their fork of restic is, according to them, more efficient for traversing the file system to build the files to prepare to send. I think mainly from https://github.com/restic/restic/commit/dea633a7b1f31c9ddfd8a9a9e04dbed3d3564802 and their glob exclusion change in https://github.com/restic/restic/commit/46df2f512af270bf36ad49c3da60b08e179ab234. [Full commit list for 0.20.0-futo.3](https://github.com/restic/restic/compare/master...futo-org:restic:futo/v0.20.0).

My impression of those changes is: They believe these are faster for both their backend and backing up Immich libraries generally.

I see your two worlds, I'd go for the second option just being bog-standard `restic` enabled, this means that users have backups immediately with free software even to FUTO's backend (or their own configured s3 whenever that arrives) and they can opt in to the optimizations/improvement with nonfree software if they desire.

I can also see a very strong argument for "standard restic works, that's the only option nixpkgs provides". We do package nonfree software but maintaining builds of one-off forks for primary compat with paid backup services feels like we're doing some work for their business (even if I generally like the company, I'm still doing free labor for them).

TBH I go one direction then the other daily on this. I wouldn't be sad if we closed this, but also I think some users with large libraries might benefit. lmk what you think I really can't decide.
