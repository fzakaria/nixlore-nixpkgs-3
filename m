From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 04:06:13 +0000
Message-ID: <45717.c416817409@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-416817409
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least with xyzPlatform, @dezgeg says these have only existed since 17.09. Honestly, that's a fairly short time frame. If we *ever* want to remove them, this is the absolute optimal time to start warning people that it could happen in the future. So the question becomes: Are we to support this API until the end of nixpkgs as we know it? If we expect we'd want them removed at any point in the distant future, we have to start discouraging their use now, or we'll never be able to do it.

IMO (again, only w.r.t. to the xzyPlatform aspect of this PR; sidenote, this PR does too many things), the difference is very minor either way. The breakage should be tiny both because of the newness of the symbols and the relative niche-ness of caring about them right now. But the benefit also isn't huge. However, the cost of having something that's slightly wrong is the kind of thing that can balloon in the future due to unforeseen circumstances, whereas current breakage is more easily understood immediately. So I lean toward adding these warnings for now and removing if and only if it ever makes sense.
