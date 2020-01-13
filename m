From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document how to backport a change into a release channel
Date: Mon, 13 Jan 2020 13:28:43 +0000
Message-ID: <77433.rc365802712@nixpkgs.nixlore.dev>
In-Reply-To: <77433.patch.d6a98987717b@nixpkgs.nixlore.dev>
References: <77433@nixpkgs.nixlore.dev> <77433.patch.d6a98987717b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77433#discussion_r365802712
X-GitHub-Login: grahamc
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
> +To [backport a change into a release branch](https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches), take note of the commit in which the change was introduced into `master`. Then check out the release branch (e.g. `release-19.09`, _not_ the channel) and use `git cherry-pick -x <original commit>`. When opening your backport PR, make sure to select the release branch as the target branch of the PR, and link to the PR in which the original change was made to `master`.

`_not_ the channel` is a bit too vague. If they don't know a release channel is named `release-19.09`, they probably won't know a channel is named `nixos-*` or `nixpkgs-*`. Add these two as examples of branches to not PR in to?
