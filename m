From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Sun, 01 Sep 2019 01:41:40 +0000
Message-ID: <67836.c526878402@nixpkgs.nixlore.dev>
In-Reply-To: <67836@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#issuecomment-526878402
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace
> I am aware it is not best practice to use custom phases, but I think the advantage here is that new tools can be easily added. If you see any better way to do this, I would like to see it.

I'd say ideally, coreboot would just have a `Makefile` in the `util` directory with targets for each of the utilities.


> One alternative I see is putting each tool in an own derivation, but using a generic expression for them. Do you think that's preferable?

I'm not sure about putting each tool into it's own derivation. 
Current disadvantage of `coreboot-utils` is that you can't have just one utility, so maybe split it.
Though it does seem to be more popular 
* https://repology.org/project/coreboot-utils/versions

My only nit currently is that it looks a bit procedural, we could use loops to make it clearer.
Fake code looks like
```
makeFlags = [ 
  "PREFIX=${placeholder "out"}"
];

preBuild = ''
  cd util
'';

buildPhase = ''
  runHook preBuild

  for util in ...directories of tools; do
    make $makeFlags -C $util
  done

  runHook postBuild
'';

installPhase = ''
  ....similar thing as build phase
'';

postFixup = ''
  ...should wrap that program here
'';
