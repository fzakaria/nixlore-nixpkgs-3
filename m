From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add maps to SC2
Date: Tue, 12 Feb 2019 16:47:10 +0000
Message-ID: <55629.rc256044925@nixpkgs.nixlore.dev>
In-Reply-To: <55629.patch.744e344171c3@nixpkgs.nixlore.dev>
References: <55629@nixpkgs.nixlore.dev> <55629.patch.744e344171c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55629#discussion_r256044925
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/sc2-headless/maps.nix b/pkgs/applications/science/machine-learning/sc2-headless/maps.nix
> @@ -7,5 +7,40 @@
> [...]
> +    sha256 = "0p51xj98qg816qm9ywv9zar5llqvqs6bcyns6d5fp2j39fg08v6f";
> +    stripRoot = false;
> +  }).overrideAttrs(o: { UNZIP = "-P iagreetotheeula";});
> +  ladder2018season2 = (fetchzip {
> +    url = "http://blzdistsc2-a.akamaihd.net/MapPacks/Ladder2018Season2_Updated.zip";
> +    sha256 = "1wjn6vpbymjvjxqf10h7az34fnmhb5dpi878nsydlax25v9lgzqx";
> +    stripRoot = false;
> +  }).overrideAttrs(o: { UNZIP = "-P iagreetotheeula";});

This seems like unnecessary repetition. Consider

```nix
let
  fetchzip' = args: (fetchzip args).overrideAttrs (old: { UNZIP = "-P iagreetotheeula"; });
in {
  ladder2018season2 = fetchzip' { ... };
```
