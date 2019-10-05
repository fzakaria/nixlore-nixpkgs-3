From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-environment: fix variable substitution
Date: Sat, 05 Oct 2019 13:29:09 +0000
Message-ID: <70137.rc331746787@nixpkgs.nixlore.dev>
In-Reply-To: <70137.rc331746615@nixpkgs.nixlore.dev>
References: <70137@nixpkgs.nixlore.dev> <70137.rc331746615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70137#discussion_r331746787
X-GitHub-Login: worldofpeace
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

If the docs say that, it's still a fairly easy change to revert
```diff
- replaceEnvVars = replaceStrings ["$HOME" "$USER"] ["\${HOME}" "@{PAM_USER}"];
+ replaceEnvVars = replaceStrings ["$HOME" "$USER"] ["@{HOME}" "@{PAM_USER}"];
```

and wasn't the motivation for this change anyways.
