From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Fri, 08 May 2020 15:10:37 +0000
Message-ID: <87268.rc422199693@nixpkgs.nixlore.dev>
In-Reply-To: <87268.rc422190973@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.rc422190973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r422199693
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -4,6 +4,13 @@ with lib;
> [...]
>  let
>  
> +  configurationEtc = if versionAtLeast config.system.stateVersion "20.09" then "nixos-containers" else "containers";
> +  configurationDirectory = "/etc/${configurationEtc}";
> +  stateDirectory = (
> +    if versionAtLeast config.system.stateVersion "20.09" then "/var/lib/nixos-containers"
> +    else "/var/lib/containers"
> +  );

I like it :) Thanks!
