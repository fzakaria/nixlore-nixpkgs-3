From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 19:47:32 +0000
Message-ID: <56110.c466140229@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-466140229
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm personally not a fan of this kind of global flags because it happens to the entire tree, resulting in large permutations and unpredictable behaviour. For example this pattern isn't usable for packages that are part of the stdenv without making our cache entirely useless for the user. That said, global config options, while not prevalent, are already a thing so not everybody shares this opinion.

What would be much more interesting to me is "enable flag to all runtime dependencies of a package". Think `replaceSystemDependencies`/`replaceDependency` but for flags/options.

Maybe it's still missing, but it's not clear to me how applying flags for just one package would work with the new format and compatibility is probably also something to look into. Giving out of tree usages a transition period seems given that a significant amount of packages changed.
