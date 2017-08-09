From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Wed, 09 Aug 2017 13:11:52 +0000
Message-ID: <28072.rc132178550@nixpkgs.nixlore.dev>
In-Reply-To: <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev> <28072.patch.d0511d242889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#discussion_r132178550
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -106,15 +106,22 @@ in
> [...]
>          this option) to command strings or directly to build outputs. The
>          aliases are added to all users' shells.
>        '';
> -      type = types.attrs; # types.attrsOf types.stringOrPath;
> +      type = types.attrs // {
> +        # merge aliases defined by the user and the defaults
> +        merge = loc: defs: default // types.attrs.merge loc defs;
> +      };

I'm not sure about this, it forces the user to have these aliases. If one wants to keep the defaults while adding more, they could always do `shellAliases = { gst = "git status"; } // options.environment.shellAliases.default;` instead.
