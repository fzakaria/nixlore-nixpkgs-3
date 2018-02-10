From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: add more dictionaries and some documentation
Date: Sat, 10 Feb 2018 15:26:38 +0000
Message-ID: <34798.c364662673@nixpkgs.nixlore.dev>
In-Reply-To: <34798@nixpkgs.nixlore.dev>
References: <34798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34798#issuecomment-364662673
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should not be using `propagatedUserEnvPackages`

Any suggestions with what to replace it with? You should have `en_US` in the
profile when installing `en_US-science`.

> and aspell itself?

Fixed.

> This only considers the method where dicts are installed separate from aspell, and not `aspellWithDicts`. Perhaps there is a better place for this comment? Otherwise, it's good to have the explanation!

The problem with `aspellWithDicts` is that it does `--set ASPELL_CONF` which breaks the above explanation.
You would need to implement `aspellWithDictsAndConfig` to make this work. This is outside of scope of this PR.

> Why are these needed? Should it not detect them?

They are "extra", opt-in.

> Quotes are not needed, and until the policy changes, they should not be included either.

Official source on that claim? I'm motivated by #27809.

> How about creating instead a `src` that can be consumed by the old `buildDict? Any reason for not doing that?

Pack files into an archive just to unpack them at the next beta-reduction? Seems crazy to me.

> Any motivation for changing the name?

Right. Fixed.
