From: "pradyuman" <pradyuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options.optionAttrSetToDocList: expose declarationPositions
Date: Sat, 26 Dec 2026 22:23:26 +0000
Message-ID: <607575.rc5063100822@nixpkgs.nixlore.dev>
In-Reply-To: <607575.rc5061129635@nixpkgs.nixlore.dev>
References: <607575@nixpkgs.nixlore.dev> <607575.rc5061129635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607575#discussion_r5063100822
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -580,6 +580,7 @@ rec {
>            inherit name;
>            description = opt.description or null;
>            declarations = filter (x: x != unknownModule) opt.declarations;
> +          declarationPositions = filter (pos: pos.file != unknownModule) (opt.declarationPositions or [ ]);

Ah yeah, so I actually decided to include this filter to mimic the filter for `declarations` and try to keep the indexes aligned (which is I think what you're hoping for as well):
```nix
declarations = filter (x: x != unknownModule) opt.declarations; # existing
declarationPositions = filter (pos: pos.file != unknownModule) (opt.declarationPositions or [ ]); # my change
```

That said, there isn't a guarantee that they match anyway, so my preference would also be to let the consumer do any filtering on their end if we're comfortable with it. Just pushed up an update that removes this filter!
