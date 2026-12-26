From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options.optionAttrSetToDocList: expose declarationPositions
Date: Sat, 26 Dec 2026 14:52:18 +0000
Message-ID: <607575.rc5061129635@nixpkgs.nixlore.dev>
In-Reply-To: <607575.patch.125ba604a9a6@nixpkgs.nixlore.dev>
References: <607575@nixpkgs.nixlore.dev> <607575.patch.125ba604a9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607575#discussion_r5061129635
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226145218.XUWi1y1VqAIYL34Ed5QJdy1PQb8LbNuQQjpcAOesnJU@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -580,6 +580,7 @@ rec {
>            inherit name;
>            description = opt.description or null;
>            declarations = filter (x: x != unknownModule) opt.declarations;
> +          declarationPositions = filter (pos: pos.file != unknownModule) (opt.declarationPositions or [ ]);

i would remove the filter here, so the list indexes match with the declarations
a doc tool can still filter the string out later. less magic here and more information preserved.
We dont state the guarantee that indexes match, but you would loose that property by filtering.
