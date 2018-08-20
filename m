From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: rework module merging
Date: Mon, 20 Aug 2018 20:35:55 +0000
Message-ID: <45038.rc211398857@nixpkgs.nixlore.dev>
In-Reply-To: <45038.rc211115722@nixpkgs.nixlore.dev>
References: <45038@nixpkgs.nixlore.dev> <45038.rc211115722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45038#discussion_r211398857
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -192,29 +192,50 @@ rec {
> [...]
> +      */
> +      byName = attr: f: modules: foldl' (acc: module:
> +        foldl' (inner: name:
> +          inner // { ${name} = (acc.${name} or []) ++ (f module module.${attr}.${name}); }
> +          ) acc (attrNames module.${attr})
> +        ) {} modules;
> +      declsByName = byName "options"
> +        (module: option: [{ inherit (module) file; options= option; }])

Ah right
