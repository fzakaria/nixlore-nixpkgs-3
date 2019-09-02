From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Mon, 02 Sep 2019 12:29:28 +0000
Message-ID: <67942.rc319937679@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r319937679
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-environment.nix b/nixos/modules/config/system-environment.nix
> @@ -8,6 +8,28 @@ let
> [...]
>  
> +  pamVariables =
> +    let
> +      absoluteVariables = mapAttrs (const toList) cfg.sessionVariables;
> +
> +      pamProfiles =
> +        map
> +          (replaceStrings ["$HOME" "$USER"] ["@{HOME}" "@{PAM_USER}"])

I'm not so fond of this but couldn't think of a better solution.

Perhaps it would be better to have a PAM specific `profileRelativeEnvVars`. Then one could have better control over which variables end up in the PAM configuration as well. For systemd to find the service-files it is sufficient to have `XDG_DATA_DIRS`.
