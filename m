From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Mon, 12 Aug 2019 15:21:53 +0000
Message-ID: <64309.rc312981466@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.c4de0bf49289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r312981466
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
> @@ -37,12 +39,50 @@ in
> [...]
> +    };
>    };
> 
>    config = {
> 
> +    assertions = [
> +      { assertion = (lcfg.latitude == null) == (lcfg.longitude == null);
> +        message = "Either specify location.latitude and location.longitude or none at all."; }

This assertion can be removed then
