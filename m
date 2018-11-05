From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.{system,localSystem,crossSystem} *values* are useless
Date: Mon, 05 Nov 2018 17:55:38 +0000
Message-ID: <49765.c435970923@nixpkgs.nixlore.dev>
In-Reply-To: <49765@nixpkgs.nixlore.dev>
References: <49765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49765#issuecomment-435970923
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth yes the `crossSystem` interface sucks for precisely the reason that there is no easy consistent way to get the build-time and run-time platforms.

@coretemp I did *not* invent such a thing. `crossSystem` already existed for years. I kept it around to not break existing documentation (at the time, the old wiki). I regret doing this; that documentation is little read now anyways.

Also, keep in mind that most of the work gone into cross compilation by me at least was *reading* undocumented interfaces, and then consolidating/deduplicating them. So we went from one internally inconsistent state with very little documentation to one mostly internally consistent state with some more documentation. Some things I kind of only want to document thoroughly once they are in a good enough state to not spill copious amounts of ink on a shitty interface I want flexibility to fix.

------

All that said, I think the solution is to change the arguments to Nixpkgs itself (with some sort of back compat provision) and then change the NixOS interface accordingly.
