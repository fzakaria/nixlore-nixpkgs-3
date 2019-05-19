From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Elm: fix "Map.! when compiling with --debug"
Date: Sun, 19 May 2019 08:53:59 +0000
Message-ID: <61680.c493739034@nixpkgs.nixlore.dev>
In-Reply-To: <61680@nixpkgs.nixlore.dev>
References: <61680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61680#issuecomment-493739034
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR. I have no push access to Nixpkgs but I'd like to provide a first review to help committers.

Thank you very much =)

> Could you provide some more information about the bug you want to fix, e.g. an upstream ticket? Could you also list under "Things done", how you regenerated that `versions.dat` file? Is the change of `versions.dat` a requirement for fixing the bug or could it be left out to be applied later with a version bump of `elm`?

Added the info to "Things done". I've used the provided script from this repo, to be completely honest I'm not sure whether updating it is required and what may happen if we don't update it (I fear heisenbugs).

> I noticed that neither of the two proposed patches are merged upstream yet. Personally I'd have a better feeling if they would be. Any chance that happens soon?

I'd say that the patches will probably never be merged upstream, as the code was reworked [in a different way](https://github.com/elm/compiler/commit/af2ea2b5baf6e47dcccca4385f6a773a981c6df2), but there is [a fork](https://github.com/CurrySoftware/compiler) that has actually included this.
This is one of the most annoying bugs, as it's impossible to work around.

> Also:
> @GrahamcOfBorg build elmPackages.elm
