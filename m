From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: rework module merging
Date: Sun, 19 Aug 2018 23:39:42 +0000
Message-ID: <45038.rc211119306@nixpkgs.nixlore.dev>
In-Reply-To: <45038.patch.526d604670a4@nixpkgs.nixlore.dev>
References: <45038@nixpkgs.nixlore.dev> <45038.patch.526d604670a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45038#discussion_r211119306
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -192,29 +192,50 @@ rec {
> [...]
> +      defnsByName = byName "config" (module: value:
> +        map (config: { inherit (module) file; inherit config; }) (pushDownProperties value)
> +        ) configs;
> +      defnsByName' = byName "config"
> +        (module: value: [{ inherit (module) file; inherit value; }])
> +        configs;
> +    in
> +    (mapAttrs (name: decls:

`flip mapAttrs declsByName (name: decls:...` would be more readable
