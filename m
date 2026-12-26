From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options.optionAttrSetToDocList: expose declarationPositions
Date: Sat, 26 Dec 2026 14:52:18 +0000
Message-ID: <607575.rc5061129635@nixpkgs.nixlore.dev>
In-Reply-To: <607575.patch.2f7042e977b8@nixpkgs.nixlore.dev>
References: <607575@nixpkgs.nixlore.dev> <607575.patch.2f7042e977b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607575#discussion_r5061129635
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -580,6 +580,7 @@ rec {
>            inherit name;
>            description = opt.description or null;
>            declarations = filter (x: x != unknownModule) opt.declarations;
> +          declarationPositions = filter (pos: pos.file != unknownModule) (opt.declarationPositions or [ ]);

i would remove the filter here, so the list indexes match with the declarations
a doc tool can still filter the string out later. less magic here and more information preserved.
We dont state the guarantee that indexes match, but you would loose that property by filtering.
