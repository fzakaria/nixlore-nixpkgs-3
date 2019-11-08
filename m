From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra fails at runtime due to buildPerlPackage changes
Date: Fri, 08 Nov 2019 19:44:23 +0000
Message-ID: <72783.c551964939@nixpkgs.nixlore.dev>
In-Reply-To: <72783@nixpkgs.nixlore.dev>
References: <72783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72783#issuecomment-551964939
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the insights @volth!

> The list of hydra's perl deps looks crafted manually including all transitive dependencies. As the time went on, the list got out of sync but nothing was broken, because buildEnv magically resolved perl dependencies, silently inserting missing ones. It might be nice, but the implicit magic is confusing. It resolves perl dependencies, but not python's, not ruby's, not lua'a

I actually tried to add all transitive perl dependencies of Hydra, but this escalated pretty quickly and I decided that this isn't a feasible approach since tracking the entire dependency graph makes the package IMHO rather hard to maintain.

> the code below should restore old behavior (just by adding a single word instead of ~10 lines on bash which also shadowed postFixup defined in buildPerlPackage), also being language-independent and giving an explicit hint of what is going on:

Agreed. This revert would cause a pretty big rebuild and I just don't think that's worth the effort.

IMHO it would be fine to add `lib.closePropagation` to automatically resolve all paths for now (to get Hydra fixed on master). Sooner or later someone (probably me as package-maintainer :sweat_smile: ) should take a closer look at the dependency-list to clean up outdated stuff.

As release isn't affected I'd also be fine to wait until the third solution works fine for us though.
