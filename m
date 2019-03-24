From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] some `recurseIntoAttrs` hackery
Date: Sun, 24 Mar 2019 14:19:56 +0000
Message-ID: <45841.c475963846@nixpkgs.nixlore.dev>
In-Reply-To: <45841@nixpkgs.nixlore.dev>
References: <45841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45841#issuecomment-475963846
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - `recurseIntoAttrs` should be called `hydraPackageSet :: Attrset -> Attrset`
> - `dontRecurseIntoAttrs` should be called `packageSet :: String -> Attrset -> Attrset`
> - `recurseIntoAttrsMaybe` should be called `packageSet`.

I would rather have a single `packageSet` configurable via a `config` option instead of having `hydraPackageSet`. I think having an option to disable stuff hydra builds by default is useful.

> Can you provide an insight on why some are "dont", and others are "maybe"?

Non-default sets are "dont", default ones are "maybe".

> Is "all" your personal choice of "interesting" attrsets?

Yes, the "dont/maybe" part was made so that "all" would be "all default sets". But now thinking about it, it does make sense to have two "all"s...

> Also, a minor nitpick, I can suggest the following refactor to propagate package set name automatically:

That's cute, will do.
