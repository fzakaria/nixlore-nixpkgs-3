From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package upgrades: Request link to changelog in commit message?
Date: Sat, 17 Nov 2018 06:59:15 +0000
Message-ID: <50483.c439594029@nixpkgs.nixlore.dev>
In-Reply-To: <50483@nixpkgs.nixlore.dev>
References: <50483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50483#issuecomment-439594029
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It would also be possible to request a link to the changelog in a `meta.changelog` field, but changelogs may change location between versions, so it wouldn't be a good place to put it in if we want automated tools to check that the Changelog link is always up-to-date.
>
>On the other hand, requesting it to just always be present in the commit message, even if it is the same Changelog as the previous one, means that there must always be a conscious effort of searching for it.
>
>### Drawbacks
>
>It's more burden when bumping a package, as it also requires fetching the Changelog. This could be mitigated by actually adding a `meta.changelog` item that would hold the link to the Changelog, for packages for which it is known not to change often.

0. I think allowing `meta` entries about changelog should happen before policy changes requiring changelog, in the sense that things that can be done cheaply and only once should be done before falling back to a more costly solution.

1. I think there might be an intermediate case: there is a stable page that doesn't change often, that contains changelog. I mean a layout like https://kernel.org/ — maybe it would also be good to reflect in meta. Changelog never existing might also be a good thing to record, to avoid making a thorough check every time instead of every year.

2. In the ideal world >50% of updates will be done by r-ryantm or equivalents. How the case when the bot does the update and testing — and changelog is always in a different place — should be handled?
