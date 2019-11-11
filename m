From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Mon, 11 Nov 2019 01:16:37 +0000
Message-ID: <70138.c552257388@nixpkgs.nixlore.dev>
In-Reply-To: <70138@nixpkgs.nixlore.dev>
References: <70138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138#issuecomment-552257388
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth After thinking about it for a while, what you suggested with a default value sounds like a good idea. Because how this PR is now, there's no way to recover from a `mkIf false`, since `the.option ? foo` returns `true` but accessing it errors. I think we could do with a much simpler interface though, even going as far as using `null` as that special value without being able to customize it. Because I think all such `attrsOf`-like options should allow unsetting keys with `null`, so there one shouldn't need to distinguish between `null` and `mkIf false`. This however also implies that the given `elemType` needs to be `nullOr`, which leads to this nicely sounding type:
```nix
let {
  nullableAttrsOf = elemType:
    /* Implementation behaves like `lazyAttrsOf (nullOr elemType)`
       description could be `attribute set of (null for unset or elemType)`
    */;
}
```

This would work really well for NixOS/rfcs#42 too. What do you think of this?
