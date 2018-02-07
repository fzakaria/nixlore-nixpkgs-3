From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Wed, 07 Feb 2018 12:59:08 +0000
Message-ID: <34444.c363761247@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-363761247
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think evaluating all of nixpkgs is beyond our Borg friend's limits currently.

OfBorg's evaluators have 16G of RAM.

> it may be worth quickly testing time/memory of a large evaluation before and after this change -- regressing too badly on this will negatively impact almost everyone and probably summon an angry mob.

Agreed :)

Especially on:

> just be sure this doesn't 2x evaluation time or something :P

> Borg may want to use a larger heap, which I think is the usual way to workaround that error. I forget the environment variable name O:).

I think we want `GC_MAXIMUM_HEAP_SIZE` but I'm not sure what to set it to. I think this eval error is reproducible outside of borg using the outpaths.nix https://github.com/NixOS/ofborg/blob/released/ofborg/src/outpaths.nix Basically:

```
cp ../ofborg/ofborg/src/outpaths.nix .; nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > outs
```

Can someone do a bit of trial and error on that? I can set the variable on the evaluators.
