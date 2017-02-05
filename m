From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Export haskellSrc2nix, hackage2nix. Prefer local builds. Name arg optional.
Date: Sun, 05 Feb 2017 21:21:23 +0000
Message-ID: <22471.c277550459@nixpkgs.nixlore.dev>
In-Reply-To: <22471@nixpkgs.nixlore.dev>
References: <22471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22471#issuecomment-277550459
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not fond of the notion of exporting `hackage2nix` et al as-is. First of all, there is a Haskell program called `hackage2nix` which may very well get it's own package on Hackage, too, so would definitely have to think about other appropriate names for this function (and probably the other, too). Secondly, I have the impression that the architecture of those functions is not well though-out yet and I planned to make quite a few changes to them (which is why I did not expose them in the first place).

I guess we can expose those functions now and just break backwards-compatibility in the future if we want to. There's probably only a handful of people in the world who care about them, so it's not that big a deal. If we do, then we should definitely choose better names though.
