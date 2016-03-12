From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages: make it easier to automate updates
Date: Sat, 12 Mar 2016 23:49:20 +0000
Message-ID: <13819.c195836392@nixpkgs.nixlore.dev>
In-Reply-To: <13819@nixpkgs.nixlore.dev>
References: <13819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13819#issuecomment-195836392
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why can't we just generate nix expressions from Godeps.json files for each project ?

Maintaining one big set of working packages is not practical for any language except Haskell because they already do all the work. It's an exponential problem that's made worse by the fact that each _commit_ is a potential candidate in go (but it's also unpractical for all the other languages IMO).

Especially for go it doesn't make much difference on the closure size since ~~all the~~most dependencies are statically linked anyways.

At least by using the project's Godeps.json we will be using the exact same set of dependencies that they vetted works with the project. It means that if we have any issue to report to upstream we will also be much more credible. I think that's quite important if we want to be perceived as a reliable platform.
