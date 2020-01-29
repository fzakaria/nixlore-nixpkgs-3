From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.31.1 -> 0.32.1
Date: Wed, 29 Jan 2020 19:59:49 +0000
Message-ID: <75545.c579933389@nixpkgs.nixlore.dev>
In-Reply-To: <75545@nixpkgs.nixlore.dev>
References: <75545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75545#issuecomment-579933389
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind having a binary dependency, it really cuts down the build times when changing the generic derivation, which needs to rebuild all the versions before it as well.

As an experiment I also once tried building all versions all the way back to the Ruby one, but turns out we don't have the required ancient LLVM version in any revision of nixpkgs, so I gave up on that.

While from a theoretical and security perspective, having a full bootstrap would probably be beneficial.
It's just not very pragmatic, given that a single build of Crystal takes almost 45 minutes on my machine and we'll most likely have to change the derivation in future.

Another option would be to split up the generic derivation into "frozen" ones, and keep one for each version that won't be touched in future. But even then it will be a major drag for mass rebuilds if any of the dependencies change.

What I would like instead is actually reducing the number of versions we keep. Crystal is still a pretty fast moving target, and if one really needs older versions they can use a specific checkout of nixpkgs. I don't think it makes sense to have anything older than 1 year in the available versions, nobody tests them to make sure they are still working, not to mention we have checks disabled for them as well, so even if they still build, they might be broken at any time.
