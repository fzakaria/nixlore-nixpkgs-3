From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPlugins: add YATP, drop exodus
Date: Sun, 09 Sep 2018 11:05:05 +0000
Message-ID: <46403.c419708290@nixpkgs.nixlore.dev>
In-Reply-To: <46403@nixpkgs.nixlore.dev>
References: <46403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46403#issuecomment-419708290
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The mass rebuild seems to by caused by dropping the split outputs of `pythonPackages.requests`.
> Is that really necessary to build the `kodi` plugins?

Hm. Looking at this with a fresh eye I now think I misunderstood what empty "dev" output of `pythonPackages.requests` on `master` did. It contains `nix-support/propagated-build-inputs` file, which now makes sense to me.

Removed that patch and fixed `yatp` expression instead. This should now go to `master`, as it no longer a mass rebuild.

But don't merge yet, I want to test this revision too.
