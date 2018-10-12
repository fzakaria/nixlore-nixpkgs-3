From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Fri, 12 Oct 2018 04:33:30 +0000
Message-ID: <44441.rc224668532@nixpkgs.nixlore.dev>
In-Reply-To: <44441.rc224581466@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev> <44441.rc224581466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#discussion_r224668532
X-GitHub-Login: mnacamura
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

Hmm... By your change, although defined in `/etc/nixos/configuration.nix`, bash aliases that have the same names as defined in `environment.shellAliases` seem not appearing in `programs.bash.shellAliases`.
