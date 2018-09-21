From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Fri, 21 Sep 2018 02:12:18 +0000
Message-ID: <46453.c423391536@nixpkgs.nixlore.dev>
In-Reply-To: <46453@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#issuecomment-423391536
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somewhat less excited. I'm glad we are deduplicating `.env` and `shellFor`, but I don't like all the partitioning (which isn't new, but seems more prominent in relative terms now that the other junk is gone). The original packages have for more granularity on the types of dependencies, which is actually useful for many things, and then we are essentially throwing it all away and recovering it.

I think I rather `passthru` all the dependency arguments to a function, and have a monoid over that, and make `shellFor` in terms of that. Thankfully that and this mostly coincide, so it's just a smallish tweak in approach.
