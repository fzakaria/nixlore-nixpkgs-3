From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Fri, 06 Sep 2019 19:58:05 +0000
Message-ID: <67942.rc321888426@nixpkgs.nixlore.dev>
In-Reply-To: <67942.rc319937679@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev> <67942.rc319937679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r321888426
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

I ended up adding `profileRelativeSessionVariables` which is PAM specific, but I still have the above `replaceStrings` since I wanted to avoid duplicating `environment.profiles`.
