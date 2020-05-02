From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-gitlab: 1.15.0 -> 2.2.0
Date: Sat, 02 May 2020 02:12:33 +0000
Message-ID: <86269.c622654108@nixpkgs.nixlore.dev>
In-Reply-To: <86269@nixpkgs.nixlore.dev>
References: <86269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86269#issuecomment-622654108
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!

> Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) [...]

What part of [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) did I not follow? (Honest question. I just read it again and can't determine where I went afoul of it.)

>[...] and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the commits.
>
> This is a lot of small bumps, I would just compile into one
>
> ```
> python3Packages.python-gitlab: 1.15.0 -> 2.2.0
> ```
Does that manual section mandate squashing of all commits? The only rule towards that direction seems to be
> * If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use git rebase -i.

None of my commits here are of "oh, forgot to insert whitespace" nature, as far as I can tell.

That manual section also says:

> * Make commits of logical units.

That's what I tried to do here. Note that I _didn't_ make separate commits for _all_ versions since 1.15.0. My reasons for the commits are as follows:

- be60e99ffb13462284a40db179065c06cd847e28 `re-format with nixfmt`: Unrelated to the version bumps. Would result in confusing / misleading change reasons being shown by `git blame` if it'd be included in a version bump commit.
- a27308cf473a2d078abf41c16ea225a366815fb9 `1.15.0 -> 2.0.0`: Major release, this bump is the reason for dropping `six` and for disabling on Python < 3.6
- 7cceb71ed740831ed7f0a5190969a4f5e2d3b9f1 `2.0.0 -> 2.0.1`: Latest patch release of 2.0 minor release group
- 548bb89f8e78c188f0eb9981087c8fb98b4b470f  `2.0.1 -> 2.1.2`: Latest patch release of 2.1 minor release group (Note that I skipped over 2.1.0 and 2.1.1)
- a7706508276dbb85f0e562a729c18ce755b6d4f9 `2.1.2 -> 2.2.0`: (Current) latest patch release of 2.2 minor release group

Yes, these are many bumps, but I think having them in the history is worthwhile. If you maintain that they are _too_ many, I'd like to at least preserve be60e99ffb13462284a40db179065c06cd847e28 & a27308cf473a2d078abf41c16ea225a366815fb9 (and squash 7cceb71ed740831ed7f0a5190969a4f5e2d3b9f1, 548bb89f8e78c188f0eb9981087c8fb98b4b470f and a7706508276dbb85f0e562a729c18ce755b6d4f9 to one single commit, resulting in a total of 3 commits), unless you insist they be all squashed into only one commit.
