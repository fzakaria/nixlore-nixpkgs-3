From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rng-tools: 6.6 -> 6.7 and libp11: 0.4.9 -> 0.4.10
Date: Thu, 25 Apr 2019 03:31:49 +0000
Message-ID: <60142.c486507245@nixpkgs.nixlore.dev>
In-Reply-To: <60142@nixpkgs.nixlore.dev>
References: <60142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60142#issuecomment-486507245
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   If we follow this to its logical conclusion we can also remove the ? null
>   default value of the args then?

In this case we can, in general we can't.

There are certain OS specific derivations (systemd comes to mind as the most obvious one) which isn't available on darwin.

>   I've got two arguments that against that:
>
>    1. The derivation stands on it's own - you make your conclusion based on
>       the assumption that it's always called with callPackage that
>       automatically passes all possible packages. (Can't think of a concrete
>       useful situation when I would do that)

Did you mean "when I wouldn't do that"? If not, I don't get it.

>    2. It makes it obvious and programmatically checkable which dependencies
>       are needed for which feature. I think that's cool to have. The

Yes, that would very cool indeed although such a tool doesn't exist to my knowledge.

>       downside is that we don't actually try to build all combinations of
>       arguments to see whether the checks are correct - so they are an
>       additional burden on the maintainers.

Indeed.

>   We could offload this discussion into an extra issue for how we want to
>   handle this in general so more people could chime in.

Discourse is probably the better forum for this kind of discussion.

>   I guess I'm less convinced of my opinion than before and I'm fine with not
>   doing it.

So otherwise this PR is good to go from your point of view?
