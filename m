From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to be keep up with security upgrades?
Date: Tue, 17 Sep 2019 19:53:08 +0000
Message-ID: <68940.c532375659@nixpkgs.nixlore.dev>
In-Reply-To: <68940@nixpkgs.nixlore.dev>
References: <68940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68940#issuecomment-532375659
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg

> […] presently the best thing is just to always update stable.

The problem with that approach is having to upgrade "arbitrarily often" to try to stay on top of security updates. That is not a viable strategy for someone using NixOS as a server OS, unless they have already perfected a continuous delivery pipeline and are willing to use lots of extra resources to deploy whenever anything at all upstream changes. And as an end user updating very often makes the probability of breakages much higher than it would otherwise be. I'm not saying the probability would be *high* — my experience with Arch Linux was that running an update approximately daily was much less error prone than other distros — but it would be higher, and for a reason which it should be possible to remove.

A workaround would be to have an upgrade script which *only* actually upgrades when there's a security update to any of the installed packages. Then running it very often would not be such a problem.
