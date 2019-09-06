From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] README.md: improve content
Date: Fri, 06 Sep 2019 19:22:26 +0000
Message-ID: <67962.rc321876921@nixpkgs.nixlore.dev>
In-Reply-To: <67962.rc320571383@nixpkgs.nixlore.dev>
References: <67962@nixpkgs.nixlore.dev> <67962.rc320571383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67962#discussion_r321876921
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/README.md b/README.md
> @@ -1,48 +1,114 @@
> [...]
> +maintainer(s). The *Nixpkgs committers* are people who have been given
> +permission to merge.
> +
> +Most contributions are based on and merged into these branches:
> +
> +* `master` is the main branch where all small contributions go
> +* `staging` is branched from master, and mass-rebuilds (changes
> +  affecting over 100 packages) and other large contributions go to this

There is no hard line as it depends on what is being rebuild and the state of Hydra. As a guideline, put 500+ in staging. If we put smaller-rebuild commits in there, then too many PR's will get blocked by required changes in staging, whereas if we only do very large rebuilds, trunk will be rebuilding all the time blocking staging.
