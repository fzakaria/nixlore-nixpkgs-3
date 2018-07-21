From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 11:28:29 +0000
Message-ID: <43825.c406789312@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406789312
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this won't work as you have lib prefix in haskell libs: `/nix/store/566jym0vydcdmpz0li5azwh5cxj36hj6-mmorph-1.1.2/lib/ghc-8.4.3/mmorph-1.1.2/libHSmmorph-1.1.2-u5n0PR0ucK5U9RRLpSUlt`.

If you limit yourself to depth 1, lots of packages will break since you have `$name/lib/$name/libfoo.hs` as a common pattern as well.
