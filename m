From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: rework module merging
Date: Mon, 27 Aug 2018 15:12:51 +0000
Message-ID: <45038.rc213011005@nixpkgs.nixlore.dev>
In-Reply-To: <45038.rc212973808@nixpkgs.nixlore.dev>
References: <45038@nixpkgs.nixlore.dev> <45038.rc212973808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45038#discussion_r213011005
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -192,29 +192,53 @@ rec {
> [...]
> +      byName = attr: f: modules: foldl' (acc: module:
> +        foldl' (inner: name:
> +          inner // { ${name} = (acc.${name} or []) ++ (f module module.${attr}.${name}); }
> +          ) acc (attrNames module.${attr})
> +        ) {} modules;
> +      # an attrset 'name' => list of submodules that declare ‘name’.
> +      declsByName = byName "options"
> +        (module: option: [{ inherit (module) file; options= option; }])

Fixed.
