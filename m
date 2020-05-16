From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Sat, 16 May 2020 18:39:06 +0000
Message-ID: <87903.c629689256@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-629689256
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thanks again for your advice!

@alexarice Ok, then I guess it's a script. Maybe agda-pkg can be used for that somehow..?

> I am still not sure how often the package index is updated either, I still think it is better to maintain our own package versions

Hmmm, `package-index` seems to be a one-person project run by @jonaprieto, but still it's in the `agda` organisation, and it seems to receive updates every odd months. Also, since it's open, we can as well send PRs there. Then the non-Nix-using (part of the) Agda community can also profit.

And we in turn profit from the listings of new and updated packages there. I wouldn't underestimate that. If we run our own library set here, we can quickly get out of sync with the rest of the community, and I would very much like to avoid that, because it would mean losing any adoption that nix might win very quickly.

I asked the maintainer of `package-index` for collaboration here: https://github.com/agda/package-index/issues/20

@alexarice If we mainly pull packages from `package-index` and add mechanisms for overrides, is that an acceptable solution for you?
