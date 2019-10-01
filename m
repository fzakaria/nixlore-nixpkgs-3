From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 01 Oct 2019 13:20:16 +0000
Message-ID: <50979.rc330052015@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc330045487@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc330045487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r330052015
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -35,42 +46,41 @@ in {
> [...]
> +          dusk-time = "22:00-23:00";
> +          temp-night = 3000;
> +        };
> +      };'';
> +      apply = c:
> +        if !(c ? redshift.dawn-time || c ? redshift.dusk-time) && !(c ? redshift.location-provider) && options.locations.provider.isDefined then
> +          c // {
> +            redshift.location-provider = lcfg.provider;

And `location.provider` is always defined because it has a default, also `c ? dawn-time == c ? dusk-time` as per assertion, so this can be
```nix
c: if ! c ? redshift.dawn-time && ! c ? redshift.location-provider
  then recursiveUpdate c {
    redshift.location-provider = lcfg.provider;
  } else c
```
