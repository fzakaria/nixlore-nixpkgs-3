From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc841: update to 8.4.1-alpha2
Date: Mon, 22 Jan 2018 23:11:22 +0000
Message-ID: <34172.c359604590@nixpkgs.nixlore.dev>
In-Reply-To: <34172@nixpkgs.nixlore.dev>
References: <34172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34172#issuecomment-359604590
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tuning heuristics of the `configuration-ghc-*.nix` override set trimmer, meanwhile..

I have (semi-) naively started with just iterating for all overridden derivations and for each overridden property of those -- turning them off individually, rebuilding and tracking the results.  That got pretty far, however..

One (somewhat predictable) problem is changing properties of one derivation (naturally) leading to changes in another one -- and so the search space suddenly becomes very large, and expensive to traverse, because:
- you no longer can independently tweak properties of derivations, and pretend things will keep working
- by extension, proper validation implies rebuild of a preferably total package set

So, we're going to have to settle on some kind of compromise strategy, naturally relying on manual guidance and, I guess, sub-optimal trimming of the override set.
