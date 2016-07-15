From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override doesn't compose
Date: Fri, 15 Jul 2016 18:36:19 +0000
Message-ID: <16394.c233032852@nixpkgs.nixlore.dev>
In-Reply-To: <16394@nixpkgs.nixlore.dev>
References: <16394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16394#issuecomment-233032852
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is true that overrides don't compose in the way you'd expect them to work in your example code. To make that happen, override would have to re-define itself on the overriden package set to take history into account, i.e. `super` would have to turn into a stack of values, possibly with some kind of `super` member so that `super.super` would allow you to move up the stack. I guess it's doable ... but I'm not sure whether it's worth the effort and added code complexity. Personally, I've never actually needed nested overrides, so I've never bothered to implement anything like this. If you have a compelling use-case, then I'd certainly be interested to know.

Anyway, if you'd like to see the `override` implementation, a good place to start is the `makeOverridable` function in `lib/customisation.nix`.

I hope this helps.
