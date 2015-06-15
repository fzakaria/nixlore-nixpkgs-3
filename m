From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify the nixos and nixpkgs channel structures?
Date: Mon, 15 Jun 2015 16:39:50 +0000
Message-ID: <7659.c112130879@nixpkgs.nixlore.dev>
In-Reply-To: <7659@nixpkgs.nixlore.dev>
References: <7659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7659#issuecomment-112130879
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't really followed this thread in detail, so I may be way off here, but one source of trouble I see is that the top-level package set is recursive, i.e. it's defined as `rec { ... }`. The Haskell NG package set makes that recursion explicit through the `self` argument, i.e. it's defined as `self: { ... }`. Mixing those two idioms might not work as expected. (I'd have to spend more time thinking about this to come up with a concrete example, though.)
