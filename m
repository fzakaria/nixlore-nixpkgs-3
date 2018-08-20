From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: rework module merging
Date: Mon, 20 Aug 2018 19:33:32 +0000
Message-ID: <45038.rc211381582@nixpkgs.nixlore.dev>
In-Reply-To: <45038.rc211115722@nixpkgs.nixlore.dev>
References: <45038@nixpkgs.nixlore.dev> <45038.rc211115722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45038#discussion_r211381582
X-GitHub-Login: symphorien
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

This does not work. The attrset here must be a module for recursive calls, and a module has its options in the attribute... `options`.
