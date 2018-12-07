From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Regenerate
Date: Fri, 07 Dec 2018 22:22:11 +0000
Message-ID: <51613.c445384009@nixpkgs.nixlore.dev>
In-Reply-To: <51613@nixpkgs.nixlore.dev>
References: <51613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51613#issuecomment-445384009
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit which marks the remaining to packages as broken, it seems fine for me now.

> @Ma27 See: #36528 for azure-cli. I don't think we will able to get notified about security issues in our npm package set. That's why I would not include packages that are no longer upstream maintained.

Yeah, I've seen several tickets requesting the change as well, so I'm optimistic that this issue can be resolved soon. Regarding the package security issues: I agree for transitive dependencies deep inside the dependency tree, but this package doesn't seem to be dead yet and is the top-level package with a locked package set.
