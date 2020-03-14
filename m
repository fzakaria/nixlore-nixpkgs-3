From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.{gitdb,GitPython}: update
Date: Sat, 14 Mar 2020 16:34:02 +0000
Message-ID: <82589.c599092971@nixpkgs.nixlore.dev>
In-Reply-To: <82589@nixpkgs.nixlore.dev>
References: <82589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82589#issuecomment-599092971
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be precise, the split happened in 2015 but the merge back only happened recently. So it may very well be that people are using `gitdb2` somewhere. That would break.

It wouldn't be difficult to fix though, so I don't see much point in backwards compatibility here.

I noticed that `smmap2` was in a similar situation (from the same devs), so I applied the same change there. `nix-review` revealed taht `gitdb2` is no longer py2 compatible, so I dropped that. I think this is ready now.
