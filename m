From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document how to backport a change into a release channel
Date: Fri, 10 Jan 2020 13:27:02 +0000
Message-ID: <77433.rc365231979@nixpkgs.nixlore.dev>
In-Reply-To: <77433.patch.d6a98987717b@nixpkgs.nixlore.dev>
References: <77433@nixpkgs.nixlore.dev> <77433.patch.d6a98987717b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77433#discussion_r365231979
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
> @@ -48,6 +48,10 @@ In addition to writing properly formatted commit messages, it's important to inc
> 
>  For package version upgrades and such a one-line commit message is usually sufficient.
> 
> +## Backporting changes
> +
> +To backport a change into a release channel, take note of the commit in which the change was introduced into `master`. Then check out the release channel and use `git cherry-pick -x <original commit>`. When opening your backport PR, make sure to select the release channel branch as the target branch of the PR, and link to the PR in which the original change was made to `master`.

Perhaps also clarify what the release branches look like, pull requests should target eg. `release-19.09` and not the channel (`nixos-19.09`/`nixpkgs-unstable`) branches directly.
