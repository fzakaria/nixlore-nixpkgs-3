From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-environment: fix variable substitution
Date: Sat, 05 Oct 2019 14:51:27 +0000
Message-ID: <70137.rc331749313@nixpkgs.nixlore.dev>
In-Reply-To: <70137.rc331746615@nixpkgs.nixlore.dev>
References: <70137@nixpkgs.nixlore.dev> <70137.rc331746615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70137#discussion_r331749313
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -75,13 +70,20 @@ in
> [...]
>                map (suffix: "${profile}${suffix}") suffixes
>              )
>            );
>  
> +        # We're trying to use the same syntax for PAM variables and env variables.
> +        # That means we need to map the env variables that people might use to their
> +        # equivalent PAM variable.
> +        # Note: PAM_USER is a PAM_ITEM, HOME is an environment variable, they have

:heart: thanks for quick response, will take a look! And yes I don't think this will be hard to fix or require big reverts or anything :).
