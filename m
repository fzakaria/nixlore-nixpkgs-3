From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell packages not matching broken version should be allowed.
Date: Mon, 17 Aug 2015 21:33:46 +0000
Message-ID: <9287.c131968626@nixpkgs.nixlore.dev>
In-Reply-To: <9287@nixpkgs.nixlore.dev>
References: <9287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9287#issuecomment-131968626
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This issue points out the friction between "maintainer" and "user". In this case, the assert helps the > > > maintainer at the expense of the users.
> > Again, I don't believe that I understand your point. Why do you think that this override affect users > negatively?

Basically just saying that from the "users" point of view, if the version supplied is no longer the known broken version that the build should or could simply be attempted with the optimistic perspective that it would succeed.  This is in contrast to your position where the assert fails so that you as the maintainer know that the nix specifications need to be updated to return things to operational mode.  However, that's also the optimistic perspective and there's no assurance that the new version isn't still broken.

Thanks for the explanation; I am closing this pull request since it's not the desired direction.  Do you know what specifically was broken with cmdlib 0.3.5?  I can submit a new pull request that either updates the "broken" check to match the 0.3.6 version or else remove the markBroken for cmdlib entirely.
