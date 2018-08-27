From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: rework module merging
Date: Mon, 27 Aug 2018 13:25:27 +0000
Message-ID: <45038.rc212973808@nixpkgs.nixlore.dev>
In-Reply-To: <45038.patch.526d604670a4@nixpkgs.nixlore.dev>
References: <45038@nixpkgs.nixlore.dev> <45038.patch.526d604670a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45038#discussion_r212973808
X-GitHub-Login: infinisil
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

I was hoping you would fix the spacing here, but oh well
