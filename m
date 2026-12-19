From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Sat, 19 Dec 2026 18:04:20 +0000
Message-ID: <603305.c7872042540@nixpkgs.nixlore.dev>
In-Reply-To: <603305@nixpkgs.nixlore.dev>
References: <603305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603305#issuecomment-7872042540
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, the more I think about it, the more this seems like it's obviously a bug in `lib.extendMkDerivation`. It offers a functionality (`transformDrv`) that fundamentally breaks `overrideAttrs` if used... when the whole point of the function is to preserve `overrideAttrs` functionality in custom builders. I notice that the only users of `transformDrv` in nixpkgs are python, chicken, and resholve... 

I'm a little unsure here. 

The docstrings in customisation.nix suggest we take care to avoid breaking override behavior like overrideAttrs, but somewhat unhelpfully say nothing about how. The dearth of good examples here doesn't help much, either.

I'm not sure what it can do about load-bearing inner/outer drv arrangements (which AFAIK are rare) unless there's a variant function for these or it takes a bool for specifying that both should be exposed and overridable. (But doing it at this level would make it easier to encourage some kind of consistent behavior/naming across packages that need.)

> is this now the only reason we still need to use `overridePythonAttrs` rather than `overrideAttrs` on python packages?

There's a teeny-tiny amount of discussion on that name in https://github.com/NixOS/nixpkgs/pull/26155 but I didn't find it nutritious enough to decide:)

> Sounds like a bad idea. Overrides _should_ produce the "same" thing aside from the specified changes. Including how further override calls will affect the object. In general, it's not reasonable to expect code to be structured such that the number of total override calls is well understood.

Thanks for putting it this way. At first I'd set aside the idea of using a signature that differs from overrideAttrs to minimize surprises, but putting it this way makes me wonder if the right thing to do is to just have a single function for overriding both at once (probably by accepting separate callables?)
