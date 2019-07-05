From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Fri, 05 Jul 2019 17:52:55 +0000
Message-ID: <59344.c508827104@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-508827104
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a somewhat broken implementation at https://github.com/deliciouslytyped/nix-rer/ currently.
The major bugs off the top of my head are
- propagated inputs aren't handled correctly (I'm not sure how the original implementation dealt with this) so `surrogate.cran.curl` doesn't build if it's the dependency of something, but it builds by itself. 
- some packages are not found both because I don't have a way to search the global namespace yet, and I haven't added the bioc package sets.
Also the codebase is still quite a mess.

but it seems to basically work.

Edit:
Oneliner example:
```
nix-shell -E "(import ./. {}).surrogate.withPackages (p: [ p.cran.purrr ])" -v --run "R --quiet -e 'library(purrr); map(list(1,2,3), ~(..1+1))'"
```
