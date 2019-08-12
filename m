From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Mon, 12 Aug 2019 02:47:54 +0000
Message-ID: <64309.rc312770156@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r312770156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -106,33 +78,20 @@ in {
> [...]
> -      providerString = 
> -        if cfg.provider == "manual"
> -        then "${cfg.latitude}:${cfg.longitude}"
> -        else cfg.provider;
> +      providerString =
> +        if lcfg.latitude != null && lcfg.longitude != null
> +        then "${lcfg.latitude}:${lcfg.longitude}"
> +        else lcfg.provider;

I think this should be
```
{
  providerString =
    if lcfg.provider == "manual"
    then "${lcfg.latitude}:${lcfg.longitude}"
    else lcfg.provider;
}
```

NixOS takes care of informing the user of unset options, and they do need to set `lat` and `lon` if they want to use the `manual` provider.
