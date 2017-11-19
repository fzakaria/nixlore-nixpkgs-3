From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Glusterfs 3.12.3
Date: Sun, 19 Nov 2017 16:18:25 +0000
Message-ID: <31782.c345528774@nixpkgs.nixlore.dev>
In-Reply-To: <31782@nixpkgs.nixlore.dev>
References: <31782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31782#issuecomment-345528774
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it really necessary to include a commit which does a version bump to 3.12.2 if the version will be changed to 3.12.3 in the same branch?

@Ma27 No, I am simply upstreaming the commits from my nixpkgs in the order that I've tested them in my production cluster.

I first bumped to `3.12.2`, updated and started testing my production cluster, but before I could upstream it, `3.12.3` got released and so I updated and tested it in another commit.

I could squash the two, but then they would no longer reflect the order in which I tested the upgrades, and it would create extra work for me (e.g. when it's merged to 17.09, I can no longer fast-forward my fork, because the 1-commit-way and the 2-commit-way will conflict) with no perceivable benefits.
