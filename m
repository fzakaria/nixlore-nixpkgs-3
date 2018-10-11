From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Thu, 11 Oct 2018 19:47:40 +0000
Message-ID: <44441.rc224581466@nixpkgs.nixlore.dev>
In-Reply-To: <44441.patch.c941577dcb68@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev> <44441.patch.c941577dcb68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#discussion_r224581466
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -33,7 +33,7 @@ let
>    '';
>  
>    bashAliases = concatStringsSep "\n" (
> -    mapAttrsFlatten (k: v: "alias ${k}=${escapeShellArg v}") cfg.shellAliases
> +    mapAttrsFlatten (k: v: "alias ${k}=${escapeShellArg v}") (cfge.shellAliases // cfg.shellAliases)

I think a better way to implement this is to have
```nix
{
  config.programs.bash.shellAliases = mapAttrs (name: mkDefault) cfge.shellAliases;
}
```

This should then have the `//` override behavior automatically through the module system. Also this allows the user to query all bash aliases by evaluating the option.
