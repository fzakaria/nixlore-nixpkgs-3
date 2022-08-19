From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement permittedUnfreePackages
Date: Fri, 19 Aug 2022 03:42:59 +0000
Message-ID: <55674.c1220216445@nixpkgs.nixlore.dev>
In-Reply-To: <55674@nixpkgs.nixlore.dev>
References: <55674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55674#issuecomment-1220216445
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A use case for a list-based option is declaring unfree packages in multiple modules. Setting `allowUnfreePredicate` multiple times in different modules does not compose. In my testing, one of the predicates "wins" and the others are (silently!) ignored. A list would allow definitions from multiple modules to merge and form a single predicate.

> We might consider saying that the predicate and the package list are joined via «or» (I hope we make the same decision everywhere)

+1
