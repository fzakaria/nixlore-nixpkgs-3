From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Wed, 09 Aug 2017 13:33:54 +0000
Message-ID: <28072.rc132184121@nixpkgs.nixlore.dev>
In-Reply-To: <28072.rc132178550@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev> <28072.rc132178550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#discussion_r132184121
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

Another option would be an `extraAliases` option, which has already become somewhat standard for config files (config/extraConfig).

But I ultimately don't think it's worth adding another option just for this rare use case. Just adding a section to the manual on how to refer to the default values (with this as an example) would be sufficient imo.
