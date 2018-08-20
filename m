From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: rework module merging
Date: Mon, 20 Aug 2018 19:31:17 +0000
Message-ID: <45038.rc211381061@nixpkgs.nixlore.dev>
In-Reply-To: <45038.rc211119306@nixpkgs.nixlore.dev>
References: <45038@nixpkgs.nixlore.dev> <45038.rc211119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45038#discussion_r211381061
X-GitHub-Login: symphorien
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

done.
