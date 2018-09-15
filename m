From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk: update to 10.13
Date: Sat, 15 Sep 2018 16:53:57 +0000
Message-ID: <46699.c421598783@nixpkgs.nixlore.dev>
In-Reply-To: <46699@nixpkgs.nixlore.dev>
References: <46699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46699#issuecomment-421598783
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva thanks for the contribution! I'd take a look at https://github.com/NixOS/nixpkgs/pull/37403 since @matthewbauer also tried something similar. Since then he's added a package for `pbzx` so that at least can be less hackish. But I'd also hold off on this for a couple of reasons:

1. As @LnL7 said, the pure `CoreFoundation` we have is going to break with this. I just opened #46704  which should improve that but I'd rather hold off on changing too much at once so we can attribute weird failures precisely. Once that has stabilized, I definitely want to update the SDK and several other Apple packages
2. I'm not 100% sure 10.13 is a good version for this. The reason is that we do try to maintain some backwards-compatibility for folks who aren't on the latest version. I think our current bound goes back to 10.11. It's quite possible that 10.13 will work just fine on older systems, but I'd want to make sure before merging.

In short, changes like this have far-reaching implications and touch a bajillion packages, so we have a fairly high bar for merging them. So just to set your expectations, I wouldn't expect this to get merged in the next few weeks (because of 1 above, and because I'll be on vacation for a couple of weeks starting next Saturday) unless one of the Darwin maintainers suddenly has far more free time than we normally do 😄
