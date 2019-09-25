From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkRemovedOptionModule: assert on removed options
Date: Wed, 25 Sep 2019 16:47:02 +0000
Message-ID: <69419.rc328229591@nixpkgs.nixlore.dev>
In-Reply-To: <69419.patch.b08b0bcbbec7@nixpkgs.nixlore.dev>
References: <69419@nixpkgs.nixlore.dev> <69419.patch.b08b0bcbbec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69419#discussion_r328229591
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -592,11 +592,15 @@ rec {
> [...]
>          visible = false;
>        });
> -      config.warnings =
> +      config.assertions =
>          let opt = getAttrFromPath optionName options; in
> -        optional opt.isDefined ''
> +        optional opt.isDefined {
> +          assertion = false;

You can do `assertion = !opt.isDefined;`
